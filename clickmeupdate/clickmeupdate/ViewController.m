
#import "ViewController.h"


@interface ViewController ()
{
    NSInteger count1;
    NSInteger count2;
    NSInteger max1;
    NSInteger max2;
    NSInteger seconds;
    NSTimer * timer;
}

@property (weak, nonatomic) IBOutlet UILabel *timer;
@property (weak, nonatomic) IBOutlet UILabel *winnerLabel;
@property (weak, nonatomic) IBOutlet UILabel *score1;
@property (weak, nonatomic) IBOutlet UILabel *Score2;
@property (weak, nonatomic) IBOutlet UIButton *buttonplayer1;
@property (weak, nonatomic) IBOutlet UIButton *buttonplayer2;
@property (weak, nonatomic) IBOutlet UIButton *playagin;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    max1 = [[NSUserDefaults standardUserDefaults] integerForKey:@"max1"] ;
    max2 = [[NSUserDefaults standardUserDefaults] integerForKey:@"max2"] ;
    [self updateTheWinnerLabel:max1 hs2:max2];
    [self startgame];
}
- (void)startgame
{
    self.playagin.enabled = NO;
    self.buttonplayer1.enabled = YES;
    self.buttonplayer2.enabled = YES;
    seconds = 30;
    count1 = 0;
    count2 = 0;
    self.timer.text = @"30";
    self.score1.text = @"0";
    self.Score2.text = @"0";
    
    timer = [NSTimer scheduledTimerWithTimeInterval:1.0
                                                 target:self
                                               selector:@selector(subtractTime)
                                               userInfo:nil
                                                repeats:YES];
}

-(void)subtractTime
{
  if (seconds > 0)
  {
      seconds--;
      self.timer.text = [NSString stringWithFormat:@"%ld" , seconds];
  }
  else
  {
      [timer invalidate];
           timer = nil;
      self.buttonplayer1.enabled = NO;
      self.buttonplayer2.enabled = NO;
      self.playagin.enabled = YES;
      
      if (count1 > [[NSUserDefaults standardUserDefaults] integerForKey:@"max1"])
      {
          [[NSUserDefaults standardUserDefaults] setInteger:count1 forKey:@"max1"];
      }
      if (count2 > [[NSUserDefaults standardUserDefaults] integerForKey:@"max2"])
      {
          [[NSUserDefaults standardUserDefaults] setInteger:count2 forKey:@"max2"];
      }
      [self updateTheWinnerLabel:count1 hs2:count2];
      
  }
}

- (IBAction)player1Button:(id)sender
{
    count1++;
    self.score1.text = [NSString stringWithFormat:@"%ld" , count1];
}
- (IBAction)player2Button:(id)sender
{
    count2++;
    self.Score2.text = [NSString stringWithFormat:@"%ld" , count2];
}

-(void)updateTheWinnerLabel:(NSInteger)max1 hs2:(NSInteger)max2
{
    max1 = [[NSUserDefaults standardUserDefaults] integerForKey:@"max1"] ;
    max2 = [[NSUserDefaults standardUserDefaults] integerForKey:@"max2"] ;
    if (max1 > max2)
    {
        self.winnerLabel.text = [NSString stringWithFormat:@"player one have the highest score all over the time %ld" , max1];
    }
    else if (max2 > max1)
    {
        self.winnerLabel.text = [NSString stringWithFormat:@"player tow have the highest score all over the time %ld" , max2];
    }
    else{
        self.winnerLabel.text = [NSString stringWithFormat:@"both players have the same score all over the time %ld" , max1];
    }
}

- (IBAction)playagin:(id)sender
{
    [self startgame];
}


@end
