Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377339;
	b=oU+/csOd7uTVVlcrGmic3QnV3oQq9+yFKukY3sqQlyjf4s8ki0RhdZWqS7qKCUVomIvl
	 u8h+6nyyy1f6YQTDNPITep3rqTVUcfLJBEmoTYxGhwgfcGQRhDyXS4Fz3x0T0wuxNoSU7
	 f7IBvxQx1NeK0ACf2zmY6ffN52RL2OBmibSTivXgInRdXoxe/l1AOTU3tliGdoWS2G2b5
	 /TJfhYTotFKW+0nd2AxGtMZfa17w7581m2nBElW5p0P9fGciBHIsIc6YzQ/wYS/+XIC5I
	 J4pYpp3YIYZTXxpR/dHv2n2bIoMgOr4KdbZq5Pgngnu209V2zqXMqHE0aiEUK8lFxeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377339;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=xOj4Xrg2eZoR+794UbHq/OxerMJIR8wEqV7ju3XahzcI16Vfj+m362wsiXE3w2Of+xFP
	 cpnZm6dWilobcqNBkJJ6OrfKpo/MAMZSGcaQG2mMYJC0ceHNwj6d2QdD2dWX7Ee4pUkga
	 3sXbuNeAydKRfL+d/xlNf2xuLo9Zm2PDLJBrfHIoTfhT6riLNgb/4JBZCgNq/cTLit3mt
	 1C4FMQ/Ng/6MVYbJ6x4/QJWmVLp9rfd5wFIOxrLwTy3KMk6je0/dLFZ+gexf0dqNv88Tg
	 FKy0vm6XISJ1e/TWg0B3h3ebz2n8VRj3XY0TxhD0mljaWdqs9/ZNMVYNmkKnSr9QRNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED6F606A322
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 09:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5722E68B05; Fri,  4 Dec 2026 10:42:14 +0100 (CET)
Date: Fri, 4 Dec 2026 10:42:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: me@noctarius.com
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>
Subject: Re: [PATCH 1/4] NFSv4.1: encode loca_reclaim in LAYOUTCOMMIT
Message-ID: <20261204094214.GA23068@lst.de>
References: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com> <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-1-d2b7dff70c94@noctarius.com>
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
In-Reply-To: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-1-d2b7dff70c94@noctarius.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

