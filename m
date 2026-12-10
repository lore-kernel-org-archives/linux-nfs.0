Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915895;
	b=pWDSvhEnUk3fiv9m+2SUGZOTnpP8F3drRScIFL70eBlDodZTEWq9U8qcsSSP8dPLGPIW
	 2WQyjvIkpjw6MtWs6OBIyNB66t9reUWVmt7MBgqZGQue7PP1T8ynTkYRFxgo7k2tut6pd
	 WvmkaKe+3IVa7wBe48E8dgji3H18l75CkHPa/2GXYt8LbJH3/5Q1UGi3IgrZZ70e4yvut
	 SnNONjYhtplFJSsQ7EvxGlCY12bMVaQtYenScNBLoLHzli9YT/wt/u70BBfQTIPixz3pQ
	 44RyH/70J9kB8gbP+RkjJhS3CrRpOS4Z4SiJZ+dlc/w6NMc9Uuk7EKmgpPbAbeOh1SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915895;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=5m1isFM0wd6395uiqSd41liXbu/0ko/h4u0+/+pECj8=;
	b=IosCdJ3U4zn5xYHFqpk/Qi3e29Sa0VGadqnOATtPOadCvVjx4A3ImgxozNRcCPMEZ6Xf
	 I2tl2idOyH4tuQdkRwy6efJ24CdXnYPlQzn3Wp/a/rA2Luhz0Q2DkS5kGmXs2yjrsY9XC
	 UbkOZSVShw7nbOGCVm3zIjUsKJepSqq+QWREeLQb56N0ObueCQrPs4TKOcPElBEIK+tRH
	 6h9sXiloqz7lEtzvt3zeSAX94+YO/jBtJTzyD+Wsg3c+aGvJwRDso1bhLk5OL9aqUkwnR
	 QPPQspMVqhoG6OW99VF4DjthZaczP8ygc8b5xxZiz/4uqu9TU3S5V46KLtnKVjuXpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F9A606A327;
	Thu, 10 Dec 2026 15:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F9A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 34F2968D0D; Thu, 10 Dec 2026 16:18:10 +0100 (CET)
Date: Thu, 10 Dec 2026 16:18:10 +0100
From: Christoph Hellwig <hch@lst.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Christoph Hellwig <hch@lst.de>,
	Daejun Park <daejun7.park@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Mark Brown <broonie@kernel.org>, linux-nfs@vger.kernel.org,
	linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pnfs/blocklayout: include linux/pagemap.h in
 extent_tree.c
Message-ID: <20261210151810.GA8698@lst.de>
References: <20261208012755.2570332-1-sashal@kernel.org>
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
In-Reply-To: <20261208012755.2570332-1-sashal@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

I don't remember having seen that pagemap.h removal on any list,
btw.

