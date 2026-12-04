Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377360;
	b=vwxpnMbNf7ijvWJMLFHB5swlpOQvkV18fLq3NN2w6FYNpmiocZjruDSChxgNMkSK2bAY
	 KX31k/FdEFYX9OaKzGuNcoIzNcFz329qST/YK5H0WYQ4AkiTg1EKiWGY7b8Tyb2PUOurN
	 n+97p05SH7hQx7fiynEzmpSYf3Vzw1BzVnfqHi1B1O1EEkFVPRl6jCAwjjjnckhRgxcMo
	 mCMGUHht3Xtf6iVdfeDI+JHoI0YyCtpSOt1SA4lfmxYzfzXvWv9od2g/baOEAJiWxy5JE
	 DkmY7XK7cXuJpt2qybhhSTyYHq7W6djIvuyTslLKbMBhrRUAn1jfAi+3YFlivXsTgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377360;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=ceDZgZqAbRZLOXiQq0pF1E/0/Zvn17bdOD6VhZPFgMTmzax9L0t8HndSm1YgNKrdmUSI
	 ciai8JRb9H92yofmYSHrRbkwzLjrqxmKGj4hxeyH9WBO5pEFbmrgpyo1kvJAriTICjpmP
	 T2YU2XviExfkUF4DrKbVXbdIIY7S5KAQKIkPHUidDdIsvqZw4xp7hHELVjxETBuxS13mI
	 Isg94ZdCxRo+HrWzT9vDgvM5pgMEqYth2Q3blp1Xd06p/gRtrJdzClK42Ik72EcDXLimr
	 a7IMM89LZ3VY9HBLbUG6YK1iMrDC7zh7+CBX25FmL7/x1UL4lsE0Gh/M+uatdbAIK0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CDB606A322
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 09:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CDB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B4F0368B05; Fri,  4 Dec 2026 10:42:36 +0100 (CET)
Date: Fri, 4 Dec 2026 10:42:36 +0100
From: Christoph Hellwig <hch@lst.de>
To: me@noctarius.com
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Chuck Lever <cel@kernel.org>
Subject: Re: [PATCH 2/4] NFSv4.1: retry a LAYOUTCOMMIT refused with
 NFS4ERR_GRACE
Message-ID: <20261204094236.GB23068@lst.de>
References: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com> <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-2-d2b7dff70c94@noctarius.com>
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
In-Reply-To: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-2-d2b7dff70c94@noctarius.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
