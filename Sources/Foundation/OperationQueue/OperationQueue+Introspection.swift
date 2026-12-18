import Foundation

public extension OperationQueue {
	
	/// The operations of the queue that are executing at the moment and are not cancelled.
	///
	/// - Warning: The operations of a queue change concurrently, so the result can be out of date
	///   as soon as it is returned.
	var runningOperations: [Operation] {
		operations.filter {
			$0.isExecuting && !$0.isFinished && !$0.isCancelled
		}
	}
	
}
