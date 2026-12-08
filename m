Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701301;
	b=XH9KmEoJBWfNFnx49pLrdNVZJGkyuqoUH8MrvSUVdqXBEbUrWARF7JUg7MxBtm/sPJpw
	 hGSnUkNsTO8PUgW4Fx3hqgmNbeX/VHYOGaLQ5N4AG1ZyXT89K/MlJFkN/SK+E6rjleExa
	 ulg/lYi8PubXL/Vly2ncMxufogHsngPtIyEVJdAF+r6Uy+A6oS851MmfHKMPVejLDRRSs
	 CCsrUp8XM5tWl9VKPYHRnOKQ5ny6IAsqgmoUuMdCLhQpTE+/a6zO07vBOME3dXqLx1oWI
	 BtytNQumfw6iQaudNrqZCEavQ+UdwG2qBdZB6iKBjr0rD9bB/GaKRSNkuZ1fJW8R5Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
	b=WsgVL3mZE2ygRZANHWXyIm84maByZe/P1ZHOv6Y5sWRHv25rM5QfWXZQfMiDsKm5A/mJ
	 rTrhaaLplyZrr8S2hJybocZMxr5fNYObWE8spg7zLG09s2o1Zhhb8eDpEmrxokIGlE1hu
	 JsGMMNgoTcmRUAck49rGXL70zZmwGqJRdMcIm3Q2xpwHYaP6W3wQvBNBmRFZW6T4Q4rKL
	 O6sYllsabbem5NKWrt8fJ2ZQkQc7xJU/JBRBY6pVDbWqijneHDaI+t4CtaTMts19y9vs1
	 84nxzzT4BNQrbJupyy7bf0PNJ0WoFLgsKJpzdSaXy8SyQVxX8RQlpevseYYvg+gfjHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1QRIwbz;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C66606A330
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 03:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C66606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1QRIwbz
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1633892b3a.0
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 19:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701301; x=1797306101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
        b=r1QRIwbzobrnZExm/RCFZHZc9apfP9ACjLcRg1+IXlCuey7fn/5erdTh4ON3Gt4PsI
         1qnzre4MJME0prdRmngjhgfPbJaASwv/CvarKsuWWwUBfQbn+IjK94SYPtLdd4/BYTaH
         YA1cuNEJ/5Uawm6rgYxE+KWj+JC3uXciFyOKiinwyLAA/gCLRguOqcL/DZ1q+eL5EktY
         q+bC5ZVFnItRKNsXoj0D0/ow6i9FKjP972pLOL3DG0myeJkO1HPxE1M8/6xQ6MyOb83i
         BkAUQiw2/KLaUeyMOSpPlh6MIwiwtVccM7Ad4rj3xEMIO1a5bdXCGfpi8/PAunIvNGBQ
         cqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701301; x=1797306101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
        b=nbXBSlXytZvWtGIyA5cNS3cJS8IIDgZlvl2+kOibgzQBYFfFeCmE+PZH0f3mELs2mM
         OV6th+zIpniy5spz+/IeamK2tN8J+hFu+u5SeTt1BR0KG6on7jB7L/9W4XfuFA/6KB5z
         ZXjeSL6FSC/qvTpouvMMPNtmnzLU2Sa6vhMpgaqSINrD/jSjEqEVAg2NhFPvN2mYHfnq
         PEOHscuBXEu4/X8/zG2q+5kUI1hXl5zhHlKu9Gvj4TKQU90La8w3ebA33bRIWcZ8zeCb
         L/1QVZGn1hyT8MI0gVme78J+ucgno3FTUV86Ov3iy8DQdkux6bskJfyAs80gqvvCYqot
         O/Sg==
X-Forwarded-Encrypted: i=1; AL+hErEGCblRAAH+33bEPYPom5QCH3QlflM3td8n3ltqfVj0CWOblQX6mCcT1wxcRnJfHo4kVVauWK78Dgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIbeCK7z49461/i84lZd1CFTMzXi2bRUmlcbZGYpQspJGVJfNJ
	rr1vtuoY0uR6WKWjUZd4N7StZxvLB0ejftB4cx3ke04mJVBc/QPod7pw
X-Gm-Gg: AZFdTZenIijw/GNFp0twwVLXaltAgz3pQxcvuzSk/O8+N4heFu7mmM7YLSqS0y8OwEO
	3UsUrIGBwClbqjTVNxiVCwG1mA/jTpG/gEh09fIdq4VblVfT5EJ3I4mxWzwrMt7r37g+0MOe2TR
	uQ1j9IUTCEGEiqOAuVtzpcAWz2rBgdnAp59duDnRbk1rA0xI5dvEFHqrhoGBOidqmLSCwb973CQ
	M2GSYHOBOKpBXWx5hsBztQl7pEQsuJfZPQBx9foI7K7KAbvC8nNZ7QSpAHikFSITrDsGW1MTgi7
	rkW6zdjlxkvw38uxVqb3qbtuBGVQtC5qLlMJRd9u8aKoLTwfJFCU8lYsd5IGvdNYUBTZp+qcc+0
	3K1wgiMt8T7lXiRTVlscWp87g4puJTXnQE8aWOg9f+4Nw8TzNXQkdJb+KBcDeYosE80C2gpzbGB
	d21Z3HO2cmmfGAKjcnPGpyu40briL0YRqVXtK6JKPHCp/5SL9gW9+WjkBa4rUQOa/iI/rUpyQtz
	20REx26ywgA7DVy6dwi4zTazwYvtNsSbaVO6dQ7ooePHXBfhK6XOh3WofpXjS5ODWwro7lWbKw5
	gzbX7vPdU2eTZznizhPnZjXrl7rShzSUxofVsVw3292t2zsr503aDRDYv91oGN7k+OsfSaQr0rw
	R5PFLwA==
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr9950694a91.14.1796701300745;
        Mon, 07 Dec 2026 19:41:40 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbcef1esm1973738a91.0.2026.12.07.19.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] xfs: punch delalloc blocks past EOF before mapping a pNFS layout
Date: Tue,  8 Dec 2026 12:41:33 +0900
Message-ID: <20261208034133.33-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130130206.GA28398@lst.de>
References: <20261126-xfs-pnfs-delalloc-eof-v1-1-509deb79a255@samsung.com> <20261130130206.GA28398@lst.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 02:02:06PM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:45:47AM +0900, Daejun Park via B4 Relay wrote:
> > @@ -192,6 +193,18 @@ xfs_fs_map_blocks(
> >  	if (WARN_ON_ONCE(error))
> >  		goto out_unlock;
> >  
> > +	/*
> > +	 * Writeback stops allocating a delalloc extent once the page it writes
> > +	 * is covered, so speculative preallocation past EOF can stay delalloc.
> > +	 * Delalloc past EOF never holds data. Punch all of it, as
> > +	 * xfs_free_eofblocks() does for preallocated files, so that a layout
> > +	 * never maps it and a LAYOUTCOMMIT never moves EOF over it.
> > +	 */
> > +	if (ip->i_delayed_blks)
> > +		xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
> > +				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
> > +				LLONG_MAX, NULL);
> > +
>
> This is basically a xfs_free_eofblocks.  I think we also should do a
> xfs_inode_clear_eofblocks_tag here, and we also need to do a
> inode_dio_wait to settle i_size after taking the iolock.

Thanks. v2 calls inode_dio_wait() right after taking the iolock in
xfs_fs_map_blocks(). For a preallocated file it also calls
xfs_inode_clear_eofblocks_tag() after the punch, as
xfs_free_eofblocks() does. For other files the tag stays, because
blockgc may still have allocated blocks past EOF to free.

Best regards,
Daejun
