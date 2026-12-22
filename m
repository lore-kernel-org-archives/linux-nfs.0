Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952024;
	b=QmaRRdJkmVd+UwKHcwi9n7Wn8QzYW0BaEsOUhjX/rmd+P/MCnBKFmcF4ik8kyQJt4yOj
	 88DLHgCk4p9UGs7U0/uLCV7Szo5PT7Nsc0Rq7PuXtT4AiL01u/Dv2zMRIsgULQ9miUuhh
	 FPTxr6UXstbSoVumqE212HqAZs60QuRTyal247v/jI8ebXe1OFRf0r7HCbrsn/yYKi2Ox
	 E8pgAjL6JAU8zVIJjDZR3e+Fq0J5up9DeYWzGTcMidpRY4r4WUAkE2pWKo3nDrDnIwMx8
	 ZtRCN5TkqqlfHruG9JDr9MZz5SwzRP7ZQtn6L0dV7ikMR8LnMVT6F2lkPB3n+PvWESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952024;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=5FG0Lkfuczyky00Y/N9LMgN92s+kwt3xCKF1m/RKfcQBkBem3vZMTON7khxlHBEVMqFG
	 LNOgVPzJ1Ko+DQcpvBitZDMjYX8jj8aUVX9542aL30Z4IrodmG43h4zBp/8E6wvgpbTFd
	 g+HjfRRgFISmVc/Cs3quGzwl6fBuRRjLvQXGWsw3daCHjVh4D2eKgx0jjmLDLEy2VRY9K
	 KZnAqMr5AnWjoKa0LLrYyJHnTkiBzWNnBdNWT9OFSKj9tDo/XeAOr66BE7o8KSgORoeJO
	 1q7ov6EZHPUTPBSCj+Vgj7Ct3Lc+UjS9/mBeZJiAs4nETQBdGmS/hh6u+xAPcRMh2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2F5606A688;
	Tue, 22 Dec 2026 15:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2F5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8A18C68D7E; Tue, 22 Dec 2026 16:07:00 +0100 (CET)
Date: Tue, 22 Dec 2026 16:07:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Haibo Zeng <coderzeng@gmail.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>, linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] pNFS: Bound GETDEVICEINFO page stream to
 received payload length
Message-ID: <20261222150700.GC7696@lst.de>
References: <20261222103322.8260-1-coderzeng@gmail.com> <20261222103322.8260-2-coderzeng@gmail.com>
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
In-Reply-To: <20261222103322.8260-2-coderzeng@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
