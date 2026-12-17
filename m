Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525695;
	b=u4HLcMX2s4VMQEjMoTtcUTBlDRQ205Dp6c36YDPG8rKZTUtpk00nQE6wESFmJYYnQfdo
	 D1UIpPLXcOEqiMCK4NNxtBgNt7RB0vf2w4nCr97Cz9EimzSkS936vd7427212OKKwaQ/C
	 26F+mXWKyMJc9ZPGHkWU+2/SFu64nJqmATBgGj5aCBThnfev/0xj2UQHvBUowNwEh9CIJ
	 hASlqzc5t6fHx9HzE7k1FtWHMWR4lnAy+ehny+D4SA1wwMxiSXbHFN2Qrg6SpEfsSCj6h
	 OE3idRf3cQFoAqu+Bxtu72py3SD731ru24ugykpCxiaRlEoeFNH1aa1Qw6yK/WrYVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525695;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=SocnvJxBQ7FySkTeMuqm+3Pp7TklqkyFPxOdaFQI9E0=;
	b=5bG7/PtxAkyX8lPjPHA1VZH8INHN6YCY/llksuZaZrZvdmSyoSlAZ3pqj2shXwV3eOyr
	 iibxoFYY/iEa03OMrykW61n40Zq0ektkdviMDsdKCfFKbz/534aiI4xMyryLDoXCwTNzj
	 uDmnbPcx0/D2nzjkGJZiTxNXLpd4YboyGFVBCTT3nQjhLVC5gLMb0jCbmsEktSYBIX9gx
	 yBaB94SQguc9rMnd330MQ6jdm/9heK/Jj1+yKnyvvFgnARge6zE2Up6jyCXy8JevziU3T
	 wzRnMDtch416JaCkItuEM3otw8ytng4j9d/D4nYIDALyUxlcEox3/Nd7eW1L/zikbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FDDD606A31D;
	Thu, 17 Dec 2026 16:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 27C42C92FA; Fri, 18 Dec 2026 01:41:33 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, cel@kernel.org, neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, trondmy@kernel.org, anna@kernel.org, agruenba@redhat.com, bfields@fieldses.org, zakinko@snowrabbit.org
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
In-Reply-To: <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
References: <20261217113808.16536-1-zakinko@snowrabbit.org> <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
Message-ID: <20261218-acl-reply-jlayton-1@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 01:41:33 +0900 (JST)

On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> It might be more palatable to do this with export_operations instead of
> inode_operations. This mainly be of interest to nfsd anyway.

Thank you for reading it. For these three patches on their own, I think
you are right: nfsd is the only caller, and an export operation would do.

I went with inode operations because of what I would like to send after
this. One part has the VFS present system.nfs4_acl and its dacl and sacl
siblings from the same operations, so a local nfs4_getfacl sees what a
client sees. The other has setattr_prepare() ask the filesystem, rather
than the owner check, whether a chmod or chown is allowed when its ACL
says so. AFS-style directory ACLs are the case I have in front of me:
there a writer of the directory may chmod a file it does not own. Both
need the inode, not the export.

If you would rather keep it to nfsd until those are worth discussing, I
can rework this round around export_operations.

> Quite a few sashiko comments on this, fwiw. You should probably have a
> look.

Thanks, I am going through them. Some are real, the ACL cache on the
client in particular, and I will fix those before the next posting.

> The main question I have is what your use case is. What are you
> planning to do with this?
>
> Are you reexporting NFS from a 3rd party server with nfsd and want to
> pass through native v4 ACLs? Or are you doing this to get access to
> native v4 acls with an out-of-tree filesystem like ZFS?

The second. What I want is ZFS with its native ACLs exported by nfsd,
without the round trip through POSIX ACLs that loses deny entries and
inheritance. ZFS is out of tree, so I looked for an in-tree user, and
the NFS client is the one I could build and test with: a re-export now
passes an ACL through unchanged. I do not have a deployment that needs
the re-export by itself.

--
Showta Ishizaki
