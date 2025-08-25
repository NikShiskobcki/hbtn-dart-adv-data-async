import 'dart:async';
import 'dart:math';

/* Task 0
Future<String> simulateNetworkCall(){
    return Future.delayed(Duration(seconds:2),(){
        return 'Recieved';
    });
}
*/

Future<String> multiStepProcess() async{
    await Future.delayed(Duration(seconds: 1));
    print('Step 1');

    await Future.delayed(Duration(seconds: 1));
    print('Step 2');

    return 'Done';
}

Stream<int> emitWithDelay(List<int> values) async*{
    for (int v in values){
        await Future.delayed(Duration(milliseconds: 500));
        yield v;
    }

}

void listenAndCancel(Stream<int> stream){
    int emissions = 0;
    late StreamSubscription<int> subscription;
    subscription = stream.listen((value){
        print('$value');
        emissions++;

        if (emissions == 3){
            subscription.cancel();
            print('Cancelled');
        }
    });
}

Future<String> simulateNetworkCall() async{
    await Future.delayed(Duration(seconds:2));

    bool fail = Random().nextBool();

    if (!fail){
        return 'Data recieved';
    }else{
        throw Exception('Fail');
    }
}

Future<String> safeNetworkCall() async{
    try{
        return await simulateNetworkCall();      
    }catch(e){
        print('Error');
        return 'Fallback data';
    }
}

Future<String> firstCall(){
    return Future.delayed(Duration(seconds:2),(){
        return 'First';
    });
}
Future<String> secondCall(){
    return Future.delayed(Duration(seconds:2),(){
        return 'Second';
    });
}
Future<String> thirdCall(){
    return Future.delayed(Duration(seconds:2),(){
        return 'Third';
    });
}
Future<List<String>> runParallelCalls() async{
    return Future.wait([
        firstCall(),secondCall(),thirdCall()
    ]);
}

void main() async{
    /*
    print('Task 0');
    print('Calling network...');
    String resultT0 = await simulateNetworkCall();
    print(resultT0); 
*/
    print('\nTask 1');
    print('Starting process...');
    String resultT1 = await multiStepProcess();
    print('Result: $resultT1');
    
    print('\nTask 2');
    print('Start emitting:');
    await for (int value in emitWithDelay([1, 2, 3, 4, 5])) {
        print('Received: $value');
    }
    print('Done!');

    print('\nTask 3');
    Stream<int> stream = emitWithDelay([1,2,3,4,5]);
    listenAndCancel(stream); 

    print('\nTask 4');
    print('Starting network call...');
    String result = await safeNetworkCall();
    print('Result: $result');

    print('\nTask 5');
    List<String> results = await runParallelCalls();
    print('$results');

}