Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322169;
	b=a+YbzUGx8HHVTW4guyGtHNYqkd2TrEg7Y8cCYsVnw3NtOBQo9891khE6qutK2il9xCki
	 ZlRCp4uxM9VwWXFR3H9uQE9IjCluJN91p9ijGFfLFamryjk6WZgXrIPTOtkCYrHJPT34N
	 vwW3I860jZKVfJf/eb7RjvlkREJZkUnjXGj0sUKaK9V9oJWC07x/xIXNOSyp3jRqcGIhh
	 eucVCTsMYXaQ2OO2wYM5FPG8uJSZnoaiDrNVhngUXZ7fYv9Q3suysuhGoK2aYtVB3zqj3
	 QlADACR4buhe3qjrPyUAgkbnZrGKwe/KAatCV6x0qxoH2NyQh4BLZvbxEw1l+OCmB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322169;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=u2MVCpsHaUP/QNwcXFFe/BIu2ZKvOE2H5wmbzUTIB1SQWIW1V+qxhqjRL9uIGrsWxr9+
	 9dhzm/SukRU318kE/NHP0T8s80TohVXxVVBznNeTdN56CAEeQEpP9dLk8O8u4/wHEpiuV
	 TxOF8khjOLrSRVU2rAJT1t+pSKVBG6xWgc12WWB9/qYsey9ej6VrG+OgDpEmN7kczZyFT
	 WZ3MJ8e4HQVj9eoubQiPCZlpNeI38Lt4/6Sv7iUlUPeJK9kejKcMDiCKXJU6pJ+hhRK4q
	 IBZvk18shL614GFJBKHODOt7kLSNeyniNgHwf9LVCCmf24NhaiSCzTKZtd5dd+1dDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956A5606A31D;
	Tue, 15 Dec 2026 08:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7626668D13; Tue, 15 Dec 2026 09:09:25 +0100 (CET)
Date: Tue, 15 Dec 2026 09:09:25 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
Message-ID: <20261215080925.GC27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

