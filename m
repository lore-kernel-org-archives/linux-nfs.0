Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289008;
	b=b+7SR68ScvCodfIr8SeArrXu07AszfX++ZxkGCJ7b3LuaXDgo85/nn+X/b0ODCr3c+TB
	 5cEIJ2sqes6WitnyMG9BnL2sc0QaJt7IopL6XpGv0wheIDIGJWhnaXrclkPjlCZ+7WEpr
	 /OiuwNhcfE5AxXiLHkRr1Z2poU1QgJ1O8+GNslfEuTmakU4eAwrl0cAax8cYa4i+/4xsv
	 3BMOD9BW6lhaCLVUilLrLdPiSsISny2luh1rJNatq2fNBrRZUOa5i1yHobnJj42mZWXmy
	 B6KinZ9Ow4staIW2eZ9LlK+cbvJqoYInEkF/bRUUbkxJallQSyvwrmr9p4rOqzS9+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289008;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3A/g2cLflmPReWfY4oT1B94HhefmEVPTqwr/g56VnQw=;
	b=gv41GCq/Om2jSLu/bnGsVTyztHyknh6o882nn+m58azuUZRIXBAomup33NHMv9qULalD
	 950eEEF6SOrkQYZbk6H8lEWY3YBFwOZe7uODez0p+0+HHFGfefoCQ2lP1pUp5099xVGpS
	 IKPluqfEEOs7ufVEvKYwZu6WB2kZaXa7CiIa2YssJI6DBWHtrBsW/ibJqlytoSNLowtSy
	 gFxhRfx7UpJqKacbBo6+o9IqDzB/Oqotb2Nd9WSFxhzwmy3/mPLdscPCUL03OUTkHIqPz
	 Cad36HqFf+Uh42VVaMuF5EsZqyEVXSHKPhD5BwUHnyqw+lI+iMNMHuaA5pHqWsrMDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oS1dcvmx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF542606A31F;
	Mon, 14 Dec 2026 22:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oS1dcvmx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4101F00936;
	Mon, 14 Dec 2026 22:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289008;
	bh=3A/g2cLflmPReWfY4oT1B94HhefmEVPTqwr/g56VnQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oS1dcvmx4WaAIff1cIY2Ixd5GRpyPhFMdRbMV1vm8S7FDKYogUOPTNfVwpK3BFdqd
	 qjjwGGS+GJLSOCahfIvjlsMuqmKdE041xW/iMhQXxLPCxaRPQ2z5EqPqqzAfiWwj2O
	 yLucAOLNJfRnbfNpdSgUTz6IztoDVq50yzkDJ+fyZzKOPgK9prmsYc+gkohAsDguSy
	 n0bIe5x8+y/IB9Ja+fSxZBLktnyqAxHqMZV1QFzG465vSXg60Z+IJjagep24xiOVai
	 3NW6D/IEXfXkw+b7cbfvRUiNrIABXxr5g9iNt4usjOTM3l0UQmgzfTtYqP5ykAfhW2
	 XonwOGZWmKRXg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:09 +0100
Subject: [PATCH 5/6] docs/vfs: document where flags of an open file go
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fmode-cleanups-v1-5-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3472; i=brauner@kernel.org;
 h=from:subject:message-id; bh=pa97FoaoM2MHMT5rtvs4ZPtflYOi4eNJBRTEIYT3ZUM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQYencQIZWGIAWAeqWs5BOIvpsJ0SdjPCZtR
 EOZQ5l9Y52JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0GAAKCRCOsFbVPuyx
 LUshEADHdHVPEVwUuygU6uosd/O+ZlOv/p6L/64b/iupUUAgvhcY+WACjZ5TehCU3EtaMtii8ps
 +HE2N2aZ4winCh3dny5wQnowKLyLDf0GCjW4kGasBCgZk6ixGXXRMBgheHNwMXgY3OtBt1B2y8Q
 +oWUCstYkWUAaL1bukmjerob5OKY83xg65nJsLDLKB3eFMtywJB/hsQhcGGzhn+YAxE6fyNiFk5
 whhdqM8d+VSseO/1pLgvmJmm0dVEQ1UE2hYeA8kyjmdZTLnJ1+OaaqCYeU6aSybSAdpkzzxAEzY
 riHtI9LNL0oogQjreu3D6v3zLTpQbJPDldFzkThf6kOYtvmj4uSyASnmwxorSy4SfVbg6oLzEcj
 sM3mPCeo5Xwe+R0hkwORnwP1Eul8qYxRvV657pamXqwzVeJHTUR1d1u3ELrYpME4ijq7qzNGsez
 huNE1zUxNDQPDU1tSKJu+gmP3wy3jgR2gWoxDWIsM4PWTjSVGogRyzTkpP+qRCQOmh45D2o7K9C
 19yfiMUXQSCHgfGWjxxEb+C4cbxOO1QQe/7H1QKx5Dh80zqAKSEzdHdqOMCRuoXCiYYYJRNk2IL
 A8gqrOnYeO2Vbvcgl+OQGlFu79Ef9/yQib8chUinohiLZ2h0MJtnWarm9t74LGcSzFAUcAe0+/h
 8FR67IiPhucUjDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

We keep getting requests for new FMODE_* bits for flags that have a
better home. Let's document where a new flag for an open file should go
so that FOP_* flags, internal open flags, inode and mapping flags and
private_data are considered first.

The examples are the requests we got this year: keeping the mappings
of a file out of the reverse mapping, telling ->atomic_open() about the
intent of an open, marking files that support dma-buf I/O, and the
directory EOF handling that ended up as FOP_DIR_EOF.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/vfs.rst | 48 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 9ab182dbbd73..5c5df3e74cd6 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -1201,6 +1201,54 @@ in the filesystem eventually ends up calling the device driver open()
 method.
 
 
+Flags of an open file
+---------------------
+
+There are several places to keep a flag for an open file and they serve
+different purposes.  ``f_mode`` is a single 32 bit field that the VFS
+tests in hot paths and we're short of FMODE_* bits.  So before adding a
+new one go through these questions in order:
+
+1. Is the flag the same for every file that uses a given struct
+   file_operations?  Then it belongs in ``fop_flags`` as a FOP_* flag.
+   For example, FOP_DIR_EOF tells the VFS that a directory can be
+   parked at a fixed position once it was read to its end.  Whether a
+   file supports a feature at all can also be expressed by the
+   presence of a method, the way ``->init_dma_buf_io_ctx()`` does for
+   dma-buf I/O.  Anything that can change after the file was opened
+   (O_DIRECT, the layout of the file, ...) has to be checked for each
+   I/O anyway.
+
+2. Is the flag only needed while the file is opened, e.g., to tell
+   ``->atomic_open()`` about the intent of the open?  Then pass it down
+   with the open as a kernel internal open flag like __O_REGULAR and
+   don't keep it around for the lifetime of the file.  The internal
+   open flags share their bits with the O_* flags of all architectures
+   so we're short of them as well.
+
+3. Is the flag a property of the inode or of the mapping rather than of
+   the open file?  Then it belongs in the inode flags or in the flags
+   of the address_space.  For example, keeping the mappings of a file
+   out of the reverse mapping is a property of the mapping no matter
+   which file it was opened through.
+
+4. Is the flag private to the code that provides the file operations?
+   Then keep it in ``private_data``.
+
+5. Is the flag per open file and set or tested by the VFS?  Only then
+   does it belong in ``f_mode``.
+
+That leaves flags that are per open file and passed between other
+subsystems without the VFS ever looking at them, e.g., set by a
+filesystem and tested by io_uring.  None of the above fits those.
+Bring them up on linux-fsdevel before taking an FMODE_* bit for them.
+
+Flags that aren't open flags never go into ``f_flags``.  fcntl(F_GETFL)
+returns ``f_flags`` to userspace, the values of the O_* flags are uapi
+and differ between architectures, and fcntl(F_SETFL) changes some of
+the bits.
+
+
 Directory Entry Cache (dcache)
 ==============================
 

-- 
2.53.0

