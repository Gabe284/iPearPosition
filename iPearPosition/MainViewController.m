#import "MainViewController.h"
#import <math.h>

static NSString * const IPearSavedTargetsKey = @"com.gabe284.ipearposition.savedTargets";
static NSString * const IPearMintColorHex = @"#8FFFC0";

@interface MainViewController () <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>

@property (nonatomic, strong) UITextField *latitudeField;
@property (nonatomic, strong) UITextField *longitudeField;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UITableView *targetsTable;
@property (nonatomic, strong) NSMutableArray<NSDictionary *> *savedTargets;

@end

@implementation MainViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [self colorWithRed:3 green:10 blue:6];
    self.savedTargets = [[[NSUserDefaults standardUserDefaults] arrayForKey:IPearSavedTargetsKey] mutableCopy];
    if (self.savedTargets == nil) {
        self.savedTargets = [NSMutableArray array];
    }
    [self buildInterface];
    [self reloadSavedTargets];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

#pragma mark - Interface

- (UIColor *)colorWithRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue {
    return [UIColor colorWithRed:red / 255.0 green:green / 255.0 blue:blue / 255.0 alpha:1.0];
}

- (UILabel *)labelWithText:(NSString *)text size:(CGFloat)size weight:(UIFontWeight)weight color:(UIColor *)color {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.font = [UIFont systemFontOfSize:size weight:weight];
    label.textColor = color;
    label.numberOfLines = 0;
    return label;
}

- (UITextField *)coordinateFieldWithPlaceholder:(NSString *)placeholder {
    UITextField *field = [[UITextField alloc] init];
    field.translatesAutoresizingMaskIntoConstraints = NO;
    field.placeholder = placeholder;
    field.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
    field.borderStyle = UITextBorderStyleRoundedRect;
    field.backgroundColor = [self colorWithRed:16 green:35 blue:24];
    field.textColor = [UIColor whiteColor];
    field.tintColor = [self colorWithRed:143 green:255 blue:192];
    field.autocorrectionType = UITextAutocorrectionTypeNo;
    field.autocapitalizationType = UITextAutocapitalizationTypeNone;
    field.clearButtonMode = UITextFieldViewModeWhileEditing;
    field.delegate = self;
    field.accessibilityLabel = placeholder;
    return field;
}

- (UIButton *)buttonWithTitle:(NSString *)title primary:(BOOL)primary action:(SEL)action {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    button.titleLabel.font = [UIFont boldSystemFontOfSize:15.0];
    button.layer.cornerRadius = 9.0;
    button.layer.borderWidth = primary ? 0.0 : 1.0;
    button.layer.borderColor = [self colorWithRed:65 green:96 blue:75].CGColor;
    button.backgroundColor = primary ? [self colorWithRed:143 green:255 blue:192] : [self colorWithRed:16 green:35 blue:24];
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:primary ? [self colorWithRed:3 green:18 blue:9] : [UIColor whiteColor] forState:UIControlStateNormal];
    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    [NSLayoutConstraint activateConstraints:@[
        [button.heightAnchor constraintEqualToConstant:46.0]
    ]];
    return button;
}

- (void)buildInterface {
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    scrollView.alwaysBounceVertical = YES;
    [self.view addSubview:scrollView];

    UIView *contentView = [[UIView alloc] init];
    contentView.translatesAutoresizingMaskIntoConstraints = NO;
    [scrollView addSubview:contentView];

    UIStackView *stack = [[UIStackView alloc] init];
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 15.0;
    [contentView addSubview:stack];

    UILabel *eyebrow = [self labelWithText:@"LEGACY LOCATION TOOLKIT" size:11.0 weight:UIFontWeightSemibold
                                     color:[self colorWithRed:143 green:255 blue:192]];
    eyebrow.text = @"iPEAR  /  LEGACY LOCATION TOOLKIT";

    UILabel *title = [self labelWithText:@"iPear Position" size:29.0 weight:UIFontWeightBold
                                   color:[self colorWithRed:237 green:247 blue:240]];
    UILabel *subtitle = [self labelWithText:@"Plan and manage test locations on your iPhone."
                                      size:14.0 weight:UIFontWeightRegular
                                      color:[self colorWithRed:157 green:178 blue:163]];

    UIView *statusCard = [[UIView alloc] init];
    statusCard.translatesAutoresizingMaskIntoConstraints = NO;
    statusCard.backgroundColor = [self colorWithRed:16 green:38 blue:26];
    statusCard.layer.cornerRadius = 10.0;

    self.statusLabel = [self labelWithText:@"PLANNING ONLY  ·  LOCATION RUNTIME NOT INSTALLED"
                                      size:11.0 weight:UIFontWeightSemibold
                                      color:[self colorWithRed:143 green:255 blue:192]];
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [statusCard addSubview:self.statusLabel];
    [NSLayoutConstraint activateConstraints:@[
        [self.statusLabel.leadingAnchor constraintEqualToAnchor:statusCard.leadingAnchor constant:12.0],
        [self.statusLabel.trailingAnchor constraintEqualToAnchor:statusCard.trailingAnchor constant:-12.0],
        [self.statusLabel.topAnchor constraintEqualToAnchor:statusCard.topAnchor constant:12.0],
        [self.statusLabel.bottomAnchor constraintEqualToAnchor:statusCard.bottomAnchor constant:-12.0]
    ]];

    UILabel *coordinateHeading = [self labelWithText:@"TARGET COORDINATES  ·  WGS-84"
                                                size:11.0 weight:UIFontWeightSemibold
                                                color:[self colorWithRed:157 green:178 blue:163]];

    UIStackView *coordinateRow = [[UIStackView alloc] init];
    coordinateRow.axis = UILayoutConstraintAxisHorizontal;
    coordinateRow.spacing = 10.0;
    coordinateRow.distribution = UIStackViewDistributionFillEqually;

    self.latitudeField = [self coordinateFieldWithPlaceholder:@"Latitude"];
    self.longitudeField = [self coordinateFieldWithPlaceholder:@"Longitude"];
    [coordinateRow addArrangedSubview:self.latitudeField];
    [coordinateRow addArrangedSubview:self.longitudeField];
    [NSLayoutConstraint activateConstraints:@[
        [self.latitudeField.heightAnchor constraintEqualToConstant:46.0],
        [self.longitudeField.heightAnchor constraintEqualToConstant:46.0]
    ]];

    UIButton *validateButton = [self buttonWithTitle:@"Validate" primary:NO action:@selector(validateCoordinates:)];
    UIButton *saveButton = [self buttonWithTitle:@"Save target" primary:YES action:@selector(saveTarget:)];
    UIStackView *actions = [[UIStackView alloc] initWithArrangedSubviews:@[validateButton, saveButton]];
    actions.axis = UILayoutConstraintAxisHorizontal;
    actions.spacing = 10.0;
    actions.distribution = UIStackViewDistributionFillEqually;

    UILabel *savedHeading = [self labelWithText:@"SAVED TARGETS"
                                           size:11.0 weight:UIFontWeightSemibold
                                          color:[self colorWithRed:157 green:178 blue:163]];

    self.targetsTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.targetsTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.targetsTable.backgroundColor = [UIColor clearColor];
    self.targetsTable.separatorColor = [self colorWithRed:38 green:58 blue:44];
    self.targetsTable.rowHeight = 58.0;
    self.targetsTable.dataSource = self;
    self.targetsTable.delegate = self;
    self.targetsTable.tableFooterView = [[UIView alloc] init];
    self.targetsTable.scrollEnabled = YES;
    [NSLayoutConstraint activateConstraints:@[
        [self.targetsTable.heightAnchor constraintEqualToConstant:190.0]
    ]];

    UILabel *footer = [self labelWithText:@"Location injection and route playback are not enabled in this build. This screen stores local planning data only."
                                     size:11.0 weight:UIFontWeightRegular
                                    color:[self colorWithRed:125 green:148 blue:132]];
    footer.textAlignment = NSTextAlignmentCenter;

    [stack addArrangedSubview:eyebrow];
    [stack addArrangedSubview:title];
    [stack addArrangedSubview:subtitle];
    [stack addArrangedSubview:statusCard];
    [stack addArrangedSubview:coordinateHeading];
    [stack addArrangedSubview:coordinateRow];
    [stack addArrangedSubview:actions];
    [stack addArrangedSubview:savedHeading];
    [stack addArrangedSubview:self.targetsTable];
    [stack addArrangedSubview:footer];

    [NSLayoutConstraint activateConstraints:@[
        [scrollView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [scrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [scrollView.topAnchor constraintEqualToAnchor:self.view.topAnchor constant:22.0],
        [scrollView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [contentView.leadingAnchor constraintEqualToAnchor:scrollView.leadingAnchor],
        [contentView.trailingAnchor constraintEqualToAnchor:scrollView.trailingAnchor],
        [contentView.topAnchor constraintEqualToAnchor:scrollView.topAnchor],
        [contentView.bottomAnchor constraintEqualToAnchor:scrollView.bottomAnchor],
        [contentView.widthAnchor constraintEqualToAnchor:scrollView.widthAnchor],
        [stack.leadingAnchor constraintEqualToAnchor:contentView.leadingAnchor constant:20.0],
        [stack.trailingAnchor constraintEqualToAnchor:contentView.trailingAnchor constant:-20.0],
        [stack.topAnchor constraintEqualToAnchor:contentView.topAnchor constant:18.0],
        [stack.bottomAnchor constraintEqualToAnchor:contentView.bottomAnchor constant:-28.0]
    ]];
}

#pragma mark - Coordinates

- (BOOL)readLatitude:(double *)latitude longitude:(double *)longitude {
    NSString *latitudeText = [self.latitudeField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *longitudeText = [self.longitudeField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (latitudeText.length == 0 || longitudeText.length == 0) {
        [self showMessage:@"Enter both latitude and longitude."];
        return NO;
    }

    NSScanner *latitudeScanner = [NSScanner scannerWithString:latitudeText];
    NSScanner *longitudeScanner = [NSScanner scannerWithString:longitudeText];
    double latitudeValue = 0.0;
    double longitudeValue = 0.0;
    if (![latitudeScanner scanDouble:&latitudeValue] || !latitudeScanner.isAtEnd ||
        ![longitudeScanner scanDouble:&longitudeValue] || !longitudeScanner.isAtEnd ||
        !isfinite(latitudeValue) || !isfinite(longitudeValue)) {
        [self showMessage:@"Coordinates must be valid decimal numbers."];
        return NO;
    }

    if (latitudeValue < -90.0 || latitudeValue > 90.0 ||
        longitudeValue < -180.0 || longitudeValue > 180.0) {
        [self showMessage:@"Latitude must be between -90 and 90; longitude must be between -180 and 180."];
        return NO;
    }

    if (latitude) {
        *latitude = latitudeValue;
    }
    if (longitude) {
        *longitude = longitudeValue;
    }
    return YES;
}

- (void)validateCoordinates:(id)sender {
    double latitude = 0.0;
    double longitude = 0.0;
    if (![self readLatitude:&latitude longitude:&longitude]) {
        return;
    }
    self.statusLabel.text = [NSString stringWithFormat:@"VALID WGS-84 TARGET  ·  %.6f, %.6f  ·  PLANNING ONLY",
                             latitude, longitude];
}

- (void)saveTarget:(id)sender {
    double latitude = 0.0;
    double longitude = 0.0;
    if (![self readLatitude:&latitude longitude:&longitude]) {
        return;
    }

    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Save target"
                                                                   message:@"Give this coordinate a name."
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
        textField.placeholder = @"Target name";
        textField.text = @"New location";
        textField.clearButtonMode = UITextFieldViewModeWhileEditing;
    }];

    __weak typeof(self) weakSelf = self;
    UIAlertAction *saveAction = [UIAlertAction actionWithTitle:@"Save"
                                                         style:UIAlertActionStyleDefault
                                                       handler:^(UIAlertAction *action) {
        NSString *name = [alert.textFields.firstObject.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (name.length == 0) {
            name = @"Saved location";
        }
        [weakSelf storeTargetNamed:name latitude:latitude longitude:longitude];
    }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:saveAction];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)storeTargetNamed:(NSString *)name latitude:(double)latitude longitude:(double)longitude {
    NSDictionary *target = @{
        @"name": name,
        @"latitude": @(latitude),
        @"longitude": @(longitude)
    };
    [self.savedTargets insertObject:target atIndex:0];
    if (self.savedTargets.count > 100) {
        [self.savedTargets removeLastObject];
    }
    [[NSUserDefaults standardUserDefaults] setObject:self.savedTargets forKey:IPearSavedTargetsKey];
    [self reloadSavedTargets];
    self.statusLabel.text = [NSString stringWithFormat:@"SAVED  ·  %.6f, %.6f  ·  PLANNING ONLY",
                             latitude, longitude];
}

- (void)showMessage:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"iPear Position"
                                                                   message:message
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

#pragma mark - Saved targets

- (void)reloadSavedTargets {
    [self.targetsTable reloadData];
    UILabel *emptyLabel = [[UILabel alloc] init];
    emptyLabel.text = @"No saved targets yet.";
    emptyLabel.textColor = [self colorWithRed:125 green:148 blue:132];
    emptyLabel.textAlignment = NSTextAlignmentCenter;
    emptyLabel.font = [UIFont systemFontOfSize:13.0];
    self.targetsTable.backgroundView = self.savedTargets.count == 0 ? emptyLabel : nil;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.savedTargets.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString * const reuseIdentifier = @"IPearSavedTargetCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseIdentifier];
    if (cell == nil) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:reuseIdentifier];
    }

    NSDictionary *target = self.savedTargets[indexPath.row];
    cell.backgroundColor = [UIColor clearColor];
    cell.contentView.backgroundColor = [UIColor clearColor];
    cell.textLabel.textColor = [self colorWithRed:237 green:247 blue:240];
    cell.detailTextLabel.textColor = [self colorWithRed:157 green:178 blue:163];
    cell.textLabel.font = [UIFont systemFontOfSize:14.0 weight:UIFontWeightSemibold];
    cell.detailTextLabel.font = [UIFont systemFontOfSize:11.0];
    cell.textLabel.text = target[@"name"];
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%.6f, %.6f",
                                 [target[@"latitude"] doubleValue],
                                 [target[@"longitude"] doubleValue]];
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    cell.selectionStyle = UITableViewCellSelectionStyleBlue;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSDictionary *target = self.savedTargets[indexPath.row];
    self.latitudeField.text = [NSString stringWithFormat:@"%.6f", [target[@"latitude"] doubleValue]];
    self.longitudeField.text = [NSString stringWithFormat:@"%.6f", [target[@"longitude"] doubleValue]];
    self.statusLabel.text = [NSString stringWithFormat:@"LOADED  ·  %@  ·  PLANNING ONLY", target[@"name"]];
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

@end
