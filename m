Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539431;
	b=g96XvRX3sGNzjAj9s6JBcFgDHxSOtnXB/XRDW2LHeJpGB82SspGAKw+pAzQsWl1Q18tp
	 F2MAV1/wgy87Dnl5HieypYL8FO3PhvHxTGm4xOn4trOp/xciGQtB7I3bsQhrx3pX/soyt
	 xLdPQA8nTt/72zEobq1crNP0ME3snIdVzcBBcIdTCZmaRAZoukXOUvjsj0k5vxM2hkQZv
	 FHPs1wDi/FxcJkzlEtK6eMBF6LtVQXvwvqd88WciNLO9alOsYRokP2Ir/nG5bpupI6lJt
	 DB9vFQeL75ImwZi5lQWQGqJJyqyov72xV0ow5ew7uOlkl8Lm+D37dDSov1F6qPeYmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539431;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5FQrmBrRZvlDrql4MORCX9GCmaVsXLZzHP/YRnaPoQY=;
	b=Gw9ajrVkbm6WE9puvJ3cIwiRaCd3PVUP5f4+IDd1J7dIhjCQoodI8eQY+FX5EwIYztwi
	 hFe6Hd+xiC9b+/sc60OHVUcUGh8I/W+VcRLe+9nJBElU6xeAjil+Jmh67h5aj/5HGCz/g
	 QjZs6vYyupVAJHcOgxY6DRvmTpMjuiLb5x3NWuVyQhk3a0VGgAe22L3geupevMFII81jY
	 Phw5BIbOIX1nx35WV4QqPlWy0KKkY2aAjdgciPtFuKj6CISDsYMrYcDaKkotCe1G92Skg
	 YHqgRrydTWNCMlzXwEoJ3LyY4PSeYC3GiBoeyx3E+NRAtnMCah7LGNWbh5tTcre64Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAedLIsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1018606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 20:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAedLIsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC071F000DA;
	Thu, 17 Dec 2026 20:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539430;
	bh=5FQrmBrRZvlDrql4MORCX9GCmaVsXLZzHP/YRnaPoQY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=SAedLIsG9hTQwSHqSP+8i6N8Cgp6XtqwvRppLUXUa3mkn53KhfO4smxddC+ZcxcYg
	 iKubFPKrk10+iJY29hQrQ4rSybqc6/z1UyqEx2vB77pp3K/lAue9qj/uElJZy1i7Jb
	 9arZHtV53CMZ8n40Uas+DABh4Zdt+L7l/dh+jCwPjTqXrASGWDwbspuYRE3uIx0K7U
	 +wpDROlsxU28BtbCti6AL85mQdGpc70G4/hQs7TVBX9YT3icsWKbSy7I1gu6JL1szb
	 If84p8l874FqIUPAmyeMZ60yl/floY3yaMUbyLZZr7Vf+c9Ws+PBWexioc4Hz0dA55
	 wSRhJntfruRNA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 622D3F40068;
	Thu, 17 Dec 2026 15:30:29 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 17 Dec 2026 15:30:29 -0500
X-ME-Sender: <xms:ZEYka9xIOVSQ7jIYZ0bhh5ryDZD2UQfUCL6HvFFSQ7ZVxGqyuoKq2A>
    <xme:ZEYka4GBOCKziGVoRhXwKcsesG-UbKpVjY5Koog3TESCH8gdJ7WP3XEgVXJTGizdL
    oQBq_UbWszUqdqMMw9x187NzVxSsPa0gQb7wg8AxLvCQZiF2GTP59Y2>
X-ME-Proxy-Cause: dmFkZTFpajWRThfEdY/wv+HtIzMygNPsueUJwikigK57tcaZ5yE1Lr6muZ5g8NQoBR+O7x
    n51L8R+MwJbwf+dxwgQYUT6lIAzkAzPyldYHeZ0zSqq6FJeRlvibba/Ni5wD2WqwFq36fj
    AW7RhSArXDya4h5qu6nLo9ZqeJF6VgmtfzcZT7G/Lw2KChIkzNnurcM0VKMLKP5Ilzyp4T
    mARQdGewrIQHtGHAKlP8XRX3mwCXG5MNbYh1Sx4w7WeDX/Zgh2I/JFP/RnIb9+NUra+c//
    pASJEi+H/v7u7h4XDD8l/bG0+Aso/3olvjkcL5r8elpcbEVvbZBl2cjqwcjf359DDNi7T3
    XVzRs7eJ7+r3tgd/gqm9NBJjZTu+qHJQdtS0b7lLvILiLCU174HrvBSo/c0rQHWhz4vShF
    MaH6lTmyg3Ul1ZObVy6Dt0ZAjbWsQWiyiPl5pZKEL1BleML4LOeqAbh/kSukhkQFN84dWE
    08+eOkvJ6T0rcHBA2RJHZN2o0tytvIktZ+oEmTGRToR42NGsJas5w+YiyAaOfzLzBCsaf6
    EPcIIijnbFtLnBuSOuZtpVccn6IqaB9rdaNlHlBUt2xu7RjjSf4oBrkdKDrjcsNV8cuFop
    3CjUPp34jnu2TRreRVKlf4ysgrR3f4hHeKlP62rXwCzPldiZ+Mzue1zjnaLA
X-ME-Proxy: <xmx:ZEYka5SoySTymQs66YzaXGlhMcd6jCgq1B26hgt4NDFBMN3mr3VqNg>
    <xmx:ZEYka13ANshvjyAuGRV4IoIX6KkW5ei5zCfxBHHiTE3H8uKNe-VBPQ>
    <xmx:ZEYka5dN_ceVpwWrZno2FAfXQcTZXrcn8Xd1cxkhPtPWq-1Cwu2bBw>
    <xmx:ZEYka9Mqxgyb4OXj5VhLkoeUaCgl91UY-tLA1KbQ8DpsRKL-hCE_dw>
    <xmx:ZEYka9U2HoMVn-WUHOeKLjkd8CngbrlO5qiWYX2sLkAhPd80WvYgW42t>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 00152780070; Thu, 17 Dec 2026 15:30:27 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AlDzdCAkMkfs
Date: Thu, 17 Dec 2026 15:30:07 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Andreas Gruenbacher" <agruenba@redhat.com>,
 "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-nfs@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Christian Brauner" <brauner@kernel.org>,
 "J. Bruce Fields" <bfields@fieldses.org>
Message-Id: <c8b63b2b-48ff-4195-b233-c31608c33ba4@app.fastmail.com>
In-Reply-To: 
 <CAHc6FU7mdXxkzCHKmP_PEMCRpXjSE7EZy4VHQhxPv4mpZO1HMw@mail.gmail.com>
References: <20261217113517.24892-1-zakinko@snowrabbit.org>
 <20261217113517.24892-2-zakinko@snowrabbit.org>
 <CAHc6FU7mdXxkzCHKmP_PEMCRpXjSE7EZy4VHQhxPv4mpZO1HMw@mail.gmail.com>
Subject: Re: [PATCH 1/3] nfsd: leave the umask to the VFS in NFSv4 creates
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, Dec 17, 2026, at 10:30 AM, Andreas Gruenbacher wrote:
> On Thu, 17 Dec 2026 at 12:44, Showta Ishizaki <zakinko@snowrabbit.org> wrote:
>> Since commit 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag"), an NFSv4
>> mount sets SB_I_NOUMASK instead of SB_POSIXACL, which tells the VFS to
>> leave the umask to the filesystem. nfsd only looks at IS_POSIXACL(), so
>> when an NFSv4.2 mount is re-exported it strips the umask before
>> forwarding the create, and a default ACL on the directory underneath can
>> no longer override it.
>>
>> nfsd does not need to strip it at all: vfs_create(), vfs_mkdir(),
>> vfs_mknod() and dentry_create() go through vfs_prepare_mode(), which
>> calls mode_strip_umask() with the same current_umask(), and
>> nfsd_create_setattr() drops ATTR_MODE afterwards. This also lets
>> S_ISGID be stripped before S_IXGRP goes, the order vfs_prepare_mode()
>> wants. On tmpfs without POSIX ACLs, a caller outside the directory's
>> group creating 02775 under umask 010 used to get 2765 and now gets 0765.
>>
>> With tmpfs exported, mounted over NFSv4.2, re-exported and mounted
>> again, and "setfacl -d -m u::rwx,g::rwx,o::rwx" on the directory, umask
>> 077 creates files as 0600 and directories as 0700, where 0666 and 0777
>> are expected. It passes on 84d2b696236c, the parent of 5aa8fd9cea2e, and
>> fails on 5aa8fd9cea2e. With this patch it passes on nfsd-testing
>> 959f772d0364, and pynfs gives the same results as without it.
>>
>> Fixes: 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag")
>
> Can you please also move mode_strip_umask() back into fs/namei.c and
> make it static again?

I'm not against doing that, but I prefer not making that change in this
series, as then the series would have to go through the VFS tree.


-- 
Chuck Lever
