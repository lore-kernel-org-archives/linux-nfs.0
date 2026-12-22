Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952053;
	b=zQvGmAqX8kS9XnbFBAlqfIhykgcdN3KTZQl/xoN89HE1qLc1+2yIPZzBxmRgjCPFdqIc
	 afwBka6uO6Q5IooCo7eo0EsEM2FmvQ8EgDoAt4Ft6NVBQW4nmuhBQafolCAW0kz9YRKt1
	 tMfV0q9NfETi/HTUNfixmCEHU+Lh3V+FD6McuEOntqGvLAhWdC+zKpOLqpWOjSd81BYIL
	 UNiKFG1wuZuj/HoAptTMQKVYcg7dnO+EbpLHMO34wNuJfVUgE/3J2dPvooAoPIXTcCOCH
	 AMxsI0m2ajj2vDQAV9QpGxPFxltyj1Dkz1sLSUpayOvEbKVFmUfEs66/V+o8OPue/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952053;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=IWh9wm7jWXtewijTTTLtty6JLUC/rCfIYO5c1MwX7Fk8ANBfAL8ba93924xtrrNPjAqc
	 qtAsx0+fMQn91N3TGlEghzUBO/dI5abgB3aFXDgP5PIpLojACPWq+mVLQN4d0LWjgJ2aj
	 xc76lwTuRG4r0/+ns3FeCk+MZr1RZHtFzwQbSZxcbWNu4XRJ35o4HBeARLGWiloVEFofp
	 cSLd37y5+h62+6H3fxs6y6xduwntuBBYsiIxKcmUDSTP50wfjX/LCYoPgnh6LMzBJhRmC
	 bfQcPU50qFQqd5joKFQZ9s2FyGS4FWZowB4LThMBdJHgYMs1Epw9p5u6anAJyt8pDcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D22D606A687;
	Tue, 22 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D22D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7B46268D7E; Tue, 22 Dec 2026 16:07:29 +0100 (CET)
Date: Tue, 22 Dec 2026 16:07:29 +0100
From: Christoph Hellwig <hch@lst.de>
To: Haibo Zeng <coderzeng@gmail.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>, linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] pnfs/blocklayout: Enforce topological volume
 ordering and non-empty concat
Message-ID: <20261222150729.GD7696@lst.de>
References: <20261222103322.8260-1-coderzeng@gmail.com> <20261222103322.8260-4-coderzeng@gmail.com>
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
In-Reply-To: <20261222103322.8260-4-coderzeng@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

