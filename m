Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317898;
	b=5nmRRvmJn0JUMPg8rZZTX9xevj8naItx5eh8DeGzPv9y9uiNhhlbESjUvYV8pnw/e2Ra
	 DLVIVp05sSWWSDjr704hopCWWY99FNR9UcVytufOBExRJtOYY6sH9ycDdYjJH4M6tpdKd
	 XZJKkJjqFW9LEuHVKApaWRbrXkrch/lS8dUXhH58nEa6Auq0aSJemseNhUB0r+nvVS9cw
	 ajoVoI52H8rH3ppHwp+m7PSWS4zS6C6R+lFZGEuCzvbt6bcpivCki+Bq9bO4lBwzsh33s
	 PDMV9BVp1RmPqz0pLOqfaoqor9IBfq202Au8PJgdzDBidU3YgxwV/sBLhQxcHcL1VKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
	b=XBbopA1efIWxh3siipE7+eqKdXKLOh6lcOceeB1mcQovwXE/0pFi3gSQ9F4sZ10x2UfF
	 S05HOjr/Frrtq2vLi3LZIF/fLl7wGS80HL0YP34niPrCxpWdr1IUQLgqdbMfe8ITteJBz
	 wJW8G6MsAtRWlEwmPjalYndXoagvYVGlQK8NT+pxnT/mNoQTmUVfOd3rS2DkCOeK/asvz
	 7pfPPq2k4Qmdfy5Ks3LlYnKC/dxmSXuGYHW93nwaqyTjwIwTBY5k79ibkmBzkZp6CmIEq
	 NVOrcb2mXKt851w1IqUXx8B2w8Zx/89KStCvtQDlAeoGx45nQjEkel6+ohHnWiO+C0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=N5MJykUQ;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA13A606A683
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 17:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA13A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=N5MJykUQ
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b76e3c8cso44680a34.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796317897; x=1796922697; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
        b=N5MJykUQGi7ObzzJPbvp15kDYZsQLMTGgj/FN13+GZi+InhuwQuxujl/Zt6HTIO+sG
         DK5Dis3R6jfinLiftVje8MsGDIpJnQ/cw7o16/F+KVMRdlaWnJ2dysnFFABTlrgIGc33
         cCkcVaGqjK4q05aiFGNXGV0XeLlMamGi9aB/tHntocZTAISjd8z0S9VBXxys4u8vL/gu
         onda9c4a3ZsH8wXJEjndEJVor513J9LQXvEmJkSYrsmuAqiNYLKYOJ8yOAFEr31Kd504
         MHDlaAH9RlF/mFg8UlsC3HjImstJrQUZlrxGEY7ou5CeJR0Ag4cqNow8faE3rAGqlP+b
         AWDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317897; x=1796922697;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
        b=S0TiBcyLhqXI0Jpl3fhfLt0QdkbVsdJgZY7T+BSzcX1wSyOFb8kAStbbhnQdHsjTQK
         M1lmAlxoKz9Sk+seXNRb+YAoXIzn8GQaL56xw7U6Kf3LUlPYPnoVDuG6A1LGCI8MyfD9
         KHSPvewQS0WDkxpKycg+/6B9gVa3EmcEKRJOm/Ek04iWpgBY3YgS9NcEHaxqD1VeCakn
         I+i0s+Ox7dkQcbVxpwjp6BdlF2wp4LmvMhqpRs5ikZvWx6d8GoPBFl/JHpAx1fgRTHQm
         kX+P6BnqVtK9MO/ZmM3iM8fN8g2rQ9EB6/ZKzLRmUge2Tet/fWBytu0meb1Qoa8SUGlP
         pyyQ==
X-Forwarded-Encrypted: i=1; AL+hErHpCwg9PoD4hE+fY3cAH/iwtArINoKCWi4+GZpEEM/c8UqtNJ51Z/GHgzNAnL335mzaYUQwiDWMcts=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AI7myaCG4QAsVDlv6uBeNmwuy73nN9OwH6u8PRVSYrPzJ+0OG
	WPHpd4inO283Om8PK6tD3V8HbdCQZjsuJ39ngUVGoELJQ3nGo/T3C5a4IhEpr4sSFoY=
X-Gm-Gg: AZFdTZd7xD17nL8rlpSuhPzRA33txcg9jAXoHMEB1oB7Ksx6pn/SDFB+O9F9u9rQXJb
	z9f1dSli6DJQ/IjI+DKTvsogffrYdkAkc0pO+CohdUg/ZCOrQe4dL6OtEFuJHq17o55stMzxN5t
	wbkqOcPpaFHz7tdCAiFDDfC3vYbr2h1GAPHhRtQZsPBvptxqQeVMw7BJrv+7t4LqOHU1w8WBG18
	p023ea3sXOT6OMlL06DtbOFFC2v+2ectgDfbSdfb05ZyPLNKvPCy6/0g70x73asWunVDGZ61MMk
	7FW/tvZKqsku7jTf4T+Y6Hs1+Chy1HqLxgCMq+Km22l/R5VfYAYCbcUfoujZdhsItbBfd11TiqB
	t79rP0mXBO+2tiUSHkU+V6aENWtHGz3DEhUtVqMJpOWheYiqFFJRzGSZAPDqcK2wKi+B3Z/3bNx
	RaGSJWonGEe6Bfbi9XNfr2OWWqkoXKvxtPCtA9riVH6EO+3brCSQB6jsYqg+NFjuXIirZc0lVCe
	UZHQGPDSkajoScSPzi6gtl2X/u6P3Ib7EdYpkezVkUZ/YpPh/T0AoeZ4aqs74eUpvXJqmaXfnxc
	EHjB5oTgHC+Zonu5DTffqgtsuFjykrisYpiduGxVfX8RCfXQg0uZ0vIHXenNXY1QEfmgdQ==
X-Received: by 2002:a05:6820:c5c2:10b0:6d7:a13d:fd7b with SMTP id 006d021491bc7-71b3942fc1cmr24442449eaf.28.1796317896596;
        Thu, 03 Dec 2026 09:11:36 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0747asm215107eaf.2.2026.12.03.09.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:11:34 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
 Thomas Haynes <loghyr@gmail.com>,
 Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Subject: Re: support for RT data checksums v2
Date: Thu, 03 Dec 2026 12:11:32 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <049F10AB-3AA6-4EE7-B521-A773456C94B8@hammerspace.com>
In-Reply-To: <20261104085929.317544-1-hch@lst.de>
References: <20261104085929.317544-1-hch@lst.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 4 Nov 2026, at 3:57, Christoph Hellwig wrote:
>  - exposing the checksum to userspace through io_uring with
>    IORING_RW_ATTR_FLAG_PI.  A prototype of this exists, but it needs
>    a bit more rework of common code than I'd like for the initial
>    review.

knfsd could use this too, as a pNFS data server.

The flexfiles v2 draft (draft-haynes-nfsv4-flexfiles-v2, Tom's on Cc)
has the client checksum each chunk it writes to a data server, and the
data server stores that and hands it back on read.  crc32c is one of
the algorithms.  With rtcsum underneath, nfsd could pass the client's
crc down with the write and return the stored one on read.

nfsd does its I/O through a kiocb, so IOCB_HAS_METADATA and a struct
uio_meta would probably work if the file side takes it from any kiocb..
today only block/fops.c looks at it.  Is your rework headed that way,
or is the prototype tied to io_uring?

The draft's checksum covers a chunk header plus the payload, one per
chunk, so it doesn't line up with a per-block crc yet.  Do you already
know of constraints there? (one tuple per fs block, crc64 for >4k
blocks, alignment?)

Ben
