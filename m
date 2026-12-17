Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529634;
	b=mNxgZz/B9XyKmVT3ehemYvo1hQ1cgNunA5i9SZ9FtNe4+x7UIAqIs+J2MsC7Tf122FAS
	 YWDuIAsPCiYArEct5pJRWEPVe/X2Tg9ZziUiWUXyuEoWgwNzZnjVwy58FJy6Zc5MipZI3
	 GdMVb8dO7c9O8uatV1SMPD6MbVQtpfvElGPt2Tzpjnjnh4pMjhqydwI/FjKw+wgXxDjKy
	 LGdf1OeV5GXHQhKWH8fyRBu1+KYJdxbZZ95/1ogJNezec2LEB/d/dyPdDpJAfh/89lP8m
	 /F9K3BBnaKdLADmc+p5aoNc9rHw0PGAYR4wQUk6mY4N1WU3BpBsvQPNcrHxbyV7hAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529634;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=64qJlMaGCsoMHLf9lqBG4sp0hBxzOX6WJ+cCZMkqKR0=;
	b=4UR8Q7vbHpFAQvOWUYnaHFrm479aHPyu+P6etgs0VLiRW7rxo3M8myUZ2f0LwRlvVly1
	 c4EFN479cibT0bJfGoSWExkwcYfXbUfOHvtDDDSVgKmlnTucaLnDy9nz5Xcn/libgnY/D
	 SfQINy7vKsr+WvuqbWT00T7g24zwFE0b/47ZmDKOflunWz0OQYJtigPQmU6d4pUoNiZqG
	 SQ6d8ob3Xycq+uT9BNsD0wv4VJuBk4nQVJpUfY2U6sRd2vxXkkDDKQVAckKU0ySuf1tf1
	 B+nwQxtxehwxjucRS3BgEuKCX0c1NoltW4xWabttw8bmoCZTIIQ26aFkhCwzGtyd/4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26763606A32D;
	Thu, 17 Dec 2026 17:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26763606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E72F9C9019; Fri, 18 Dec 2026 02:47:11 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chuck Lever <cel@kernel.org>, Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Cc: Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>, Christoph Hellwig <hch@infradead.org>, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
Message-ID: <20261218-acl-reply-cel-1@snowrabbit.org>
In-Reply-To: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
References: <20261217113808.16536-1-zakinko@snowrabbit.org> <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org> <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com> <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Date: Fri, 18 Dec 2026 02:47:11 +0900 (JST)

On Thu, Dec 17, 2026, at 12:17 PM, Chuck Lever wrote:
> A similar mechanism has already been proposed:
> https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.org/
> And NAK'd:
> https://lore.kernel.org/linux-nfs/abAb8NYJECfXkRLg@infradead.org/

Thank you for the pointers. I had not found Mike's series before
sending, and I should have cited it in the cover letter. I have read
the thread now, including your reply on export_operations and
Christoph's NAK.

It also means part of my reply to Jeff was wrong: I offered to move
these hooks into export_operations, which is the shape you had already
objected to. Please disregard that offer.

Christoph wrote that this would have to be done properly rather than
as a passthrough special case. I tried to go that way, and the series
differs from Mike's in these places:

  - The hooks are inode operations, next to ->get_acl/->set_acl, so a
    local filesystem implements them the same way the NFS client does.
  - What crosses the VFS is a decoded struct nfs4_acl, not wire bytes.
    nfsd keeps the XDR to itself.
  - nfsd handles acl, dacl and sacl in full on this path, which I
    understood to be what you asked for in February.

I may well have misread what either of you would want, and I would be
glad to hear if it is still the wrong direction. I understand that
Christoph's objection is also to NFSv4 ACLs in Linux at all, which
these differences do not answer.

> Please do not add NTFS.

Understood. I will leave it out of this series.

Thanks,
Showta
