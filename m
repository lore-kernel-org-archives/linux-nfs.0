Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322088;
	b=mR9dbVW5A5yKaoTWTKWiqr8YjHxw/iAqKjNA897r2M5Fdufhwxxiu7GbtQ0QplTOAyZV
	 NhVsH+YBb1ir799gngvV1GbLSmM8bWwr/sXnwra+p46+iLNRctwsr4gg7G2EMrb5HECnS
	 UOYQjxEr5RHCszraWIZNhHCmHlX3ECTvh1id7dYoDfUhj0n3eZguwXUhipjxKHA4J/F2R
	 6J5m6O/umOmCsGgLt3hOQTIJgpSDFdy30EUim1ab7mKNBMmjPkEKTXlcmVdtvgLkrkOXT
	 ek+MH8a2YnyrtXj2spvHW5d7SRONg9E0xngHWdmpYw1RSJPMBgz0pz38Bg9/ZnScOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322088;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=A8TjgXrsh3BNcgnLTo7fAW3DtFxdr9wF7umyStwZEQw=;
	b=WTs87sSgjWxcigWc3Tc0BFUbG35sBscFx3t1jk2tMPejqyVTNbb0YFpBiBSzZ1mWT3dn
	 ALbCrTgznEoc9QeP8McufO41Or2CDh0SWCUqJ4PMFc4Ej5jqgTUztPBS616N0w3kMKzVw
	 ihTsod+2C3ya/LJyD1irctbjj+s4mFRaEpUXJqNJKKl+EeYi5+8uyQpJ7BtmCg5Lp3ZMT
	 3GyOARWObIANvTjF1AU9TU1Gp5enVkGr/r0YLadA8g2urQ0L3X5RUdIcWB/mTKumAzTk4
	 VSJiY/EoAvqarewH7AwEPUCGeZPTQQvyUPAjlOBp9Jmjcg6CCItWsw+YJeguvEZFL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC37606A31D;
	Tue, 15 Dec 2026 08:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2BE3368D13; Tue, 15 Dec 2026 09:08:04 +0100 (CET)
Date: Tue, 15 Dec 2026 09:08:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 0/6] fs: free up FMODE_* bits
Message-ID: <20261215080803.GA27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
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
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Theres some other relatively low hanging fruit.

 - FMODE_LSEEK should be able to go away now that the no_llssek
   madness is gone
 - FMODE_32BITHASH / FMODE_64BITHASH are a weird side-band to
   pretend nfsd is a compat process for ext4 and now the nfs
   client.  If nfs is switched to only look at them in readdir
   and store the plain offset in seek only like ext4 it could
   simply be passed in the readdir context.  If not we could
   either shoehorn this into task_struct similar to the actual
   compat tasks, or look into also passing flags into lseek,
   which would be a bit ugly.

