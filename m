Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021723;
	b=0EeISkZB0ysP5fCxyMiNS3NGiTfP4FNnSDstLllryAcQJLCh3HRCScl08/gN3R86ysTs
	 WOD2V0Rc9iSq7hP1Se6VnXfEuQH1qj0BEV42tbhJPavSwKnA8MzqDroDQMhT2vMw/tPXi
	 ExPr4IMGJ0IrFAXGN7qKuaz4DpWAMvqY38khjgyeHFdROHXzGxlDLYLAZ7rT0Ygi8Zbjy
	 j6Nx6T0gF0ZYi6Os4Wp/pNM4tQcSXfr64TZqKRc/6YgKn7kg9ivorim6KTrlnKRwIzOJu
	 0ccwyhQJtJ9rsIyA/WlZT48gexhPpw2uGdavnfxKFThncF+8B1m/TAz8faFazN5lfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021723;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pQpa2ssTQ8I8OYeET9dClrZNvJ7FdOwzpa1YKidum6I=;
	b=Xu8w3gfU5jugPfFUwCclmbt0u+IPts6IRTPSc0qz/grE5nI5hA+teyJ7w8s7VcR4sojV
	 AR29zvxhfRFZiQgc6Mm6IHVt38dMyXEHfmARybQQtu6VJsi8N8w0EAKPEumTPLVd85DWM
	 fT1U2o/ZvO+9z84OxkpcGrJAPAkD5R86Nm4lEI3rlfMzdH9PqPbB0m7Nuh3sWs2yRbcmj
	 lH/x4U3yIvEJDHzchYVdTKYUo/jro83T8aWUl3db/VoaDrjSlVcP/AgBSVWdgpyYI7B21
	 UK0jg5kK9KmycgLtrSC/rwWCiAZskb0MgC74eGrdWzyX1RO7UITFl3j1Z8qBueJC4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=PVJbw7wg;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF2F6606A333;
	Wed, 23 Dec 2026 10:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=PVJbw7wg
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 62601C9341; Wed, 23 Dec 2026 19:28:40 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798021720;
	bh=pQpa2ssTQ8I8OYeET9dClrZNvJ7FdOwzpa1YKidum6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PVJbw7wg/BkumJCHfKvqBN6k3KcpkqRvFu7s85pBi2VfoIH3Z5mxoPXz5lOAoF2Qk
	 Da6txabep7gkp3Yo+8boP3gsrwxIrlRrODcSDhDhHTt6FCjOVeczrP1FqHDN3U4oGF
	 toptiNeysSHV0YTT/4rRF8J+qiPU9HdLGyYDl/S+yWnQ6ec0gq5nPJCNpGrobZYpd5
	 XOcC6GcYVCmyerSUzTBz2eZGLnHh07IYs+p/fs8IHYqr7t2DzHn/SxjYSVRFZx4uGG
	 v19suRUm4D68Q1TLLAguuE0co12G1WG0w82H5X34a2DwgbKDBAD+GjPKcw8lnvUMqC
	 4XYjMkjjw/hBQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Christoph Hellwig <hch@infradead.org>, Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>,
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Andreas Gruenbacher <agruenba@redhat.com>,
 "J. Bruce Fields" <bfields@fieldses.org>, Christoph Hellwig <hch@lst.de>,
 Mike Snitzer <snitzer@kernel.org>,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [RFC PATCH v2 0/3] NFSv4 ACLs between filesystems and nfsd
Date: Wed, 23 Dec 2026 19:28:39 +0900
Message-ID: <20261223-acl-reply-hch-1@snowrabbit.org>
In-Reply-To: <ayk0JP-aCenlzl6h@infradead.org>
References: <20261221112732.23296-1-zakinko@snowrabbit.org>
 <d3ad0ac5-5666-4475-9a4c-c5a04ef0e6f9@app.fastmail.com>
 <ayk0JP-aCenlzl6h@infradead.org>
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
Content-Transfer-Encoding: 7bit

Hi Christoph, Chuck,

Thank you both for explaining this.

I did mention ZFS in the cover letter, and the inode operations in v2
would have been open to any filesystem. I understand now that this is
not acceptable, and I am dropping them. I am not proposing NFSv4 ACLs
for the VFS or for local filesystems.

I would still like to ask about the re-export alone. Christoph, you
recommend a userspace server for it, because translating to the VFS
semantics and back does not work out. For the ACL I tried to avoid that
translation. I have reworked the series so that nfsd hands the ACL to
the NFSv4 client directly, without going through the VFS or a POSIX ACL,
and the server underneath decides what it means. All of the code is in
the client, nfsd and nfs_common, and it has no interface for other
filesystems.

Chuck, in March you wrote that you recognize the need to avoid ACE
mapping when NFSv4 is re-exported, and that you would accept a clean
implementation of that. Is that still something you would look at, given
what Christoph says here? If so, I will post the reworked series. If
not, I will leave it there.

Regards,
Showta
