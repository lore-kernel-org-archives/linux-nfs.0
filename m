Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692691;
	b=4eJouLxAcQt/1iiahPs3qRhdcWdtLqdmvjyMniAjATrEeNtjjxtrAVRPBFYmqYOAJjZr
	 Ow5rC89ywJh9ddRaHV/tPpwVW4rlLsbMcCt0A7uw+pZGDi6gftYZjMN1uXfpoJSyfQOQZ
	 P61Xh8MeKtHzeUWcVVkiLvBj3Vq+ty20sD+twAJr09qrVcR79YQMEE292oo3oh4So7H6L
	 TXyMxlEzTzcXD5PP+OZNEySNh9hVGE6hdsyJSEAo5ttdGeEwCqCAL84xq8Smf22+6/dIe
	 1wOo7XRQUm4IxIiI5pIulA+AqSmslta6RhOe3FKLj/3eRG/DeQiFnzEdPca7RU/tfhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692691;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Debian-User;
	bh=Eo/BY3msb+IaPLcVaveeQI1WVCYlToIm3Zxhwmx8DoU=;
	b=Tj2diNdib0TWCRly+QrA56hXPGsYGYKTRrGkJRmAtnPuBnYM3rqmByB5p0CeAaY20Gd0
	 wIJM7xyAdN+RBbc9eP/qzsqOkRE8ouzMuJ6Q38imb4NOYf0PqjzIPQovJrdzI5NEXfh+t
	 6c8tr1p8ju6iw0vpB4H3GdymuLAp3rUG7zf8foFzaHI8vCWR4tll8pyDPtmwj2WTfNdp3
	 rLI4nmVtE4XX/2dsMTHIyLud5+DIOoocNv8pUyH+HOh8M/7ACz3ryJPjNzBRT37G0Nyfe
	 ba4jB3rn32ub6qxUbt3nkq/265x8cANlxe1ewb+Zpg+4rPFLBhAr2+LuiyixCMIr+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=cv99z9wF;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07506606A32F;
	Sat, 19 Dec 2026 15:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07506606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=cv99z9wF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Eo/BY3msb+IaPLcVaveeQI1WVCYlToIm3Zxhwmx8DoU=; b=cv99z9wFMOJ8E2A6hytm5oRHMS
	Ue+4IA/uFDxnQ8DuIbxyf58OeBM0O4uPCMGPoP9NDZxTTEa+4vM6Y0IaaUKJGGipqcvYEcYZfvBKy
	Lu+EqGtjWuw1hEG+a9KOYBTzeNN5rQlfvv/TnOZHmeQRjK3G7Ed1txQ2rWmS1mdEfDhhZWoFyy3Bx
	zj78Iw3DWATHsv4MVW4xpNXgau7xBNI3FE1Otd6VEOs3CgZEWDVvA+DkSC7yxZJN+eaKuSlcU/vQt
	G4a05Lg92OhkS6Bn3i6NYBICz/cE07dsqbOzO/FI2+zyF+KrnKxKMD388WF13JjSoPF5kW+e9f34o
	ojEEO8iw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <carnil@debian.org>)
	id 1xevzK-001Mac-1c;
	Sat, 19 Dec 2026 15:04:46 +0000
Received: by eldamar.lan (Postfix, from userid 1000)
	id A673ADC148F; Sat, 19 Dec 2026 16:04:45 +0100 (CET)
Date: Sat, 19 Dec 2026 16:04:45 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: Avi Weiss <thnkslprpt@gmail.com>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Chuck Lever <cel@kernel.org>
Cc: Linux kernel -stable discussions <stable@vger.kernel.org>,
	Linux kernel regressions <regressions@lists.linux.dev>,
	linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [regression] After backport of 702d55edc017 ("SUNRPC: wake poll
 waiters when an empty pipe is unlinked") to at least 6.12.y and earlier:
 "nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe" log spam
 when nfsd shutdown
Message-ID: <ayadDbOGggKFTKqj@eldamar.lan>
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
X-Debian-User: carnil

Hi

Reproduced it in 7.3.10, but as well down to 6.12.y and 6.1.y
backports. After the 702d55edc017 ("SUNRPC: wake poll waiters when an
empty pipe is unlinked") and its backports to stable series, when
shutting down nfsd, log get high frequently spammed with:

Dec 19 14:17:06 hostname systemd[1]: Stopping nfs-server.service - NFS server and services...
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
Dec 19 14:17:06 hostname nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe
[...]

This possibly could be fixed as well in nfs-utils, as per report in
https://lore.kernel.org/linux-nfs/18b45da6abb51186d62cc0f8fb559fe8fa2bd0d2.1795106790.git.bcodding@hammerspace.com/
but is at least percieved as regression from the above commit.

Should it be fixed in nfs-utils or is reporting this a regression the
right thing?

#regzbot introduced: 702d55edc017632a0c39c1d4bdd579bdbadfd730

Regards,
Salvatore
