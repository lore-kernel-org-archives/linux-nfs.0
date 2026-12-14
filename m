Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288995;
	b=GtQYWAlfP+qgawx+FALuHB9/pmUb583F3Vj+RG323C5ZLFfPjxuiHLABKHgqyNS/UV3e
	 beW7JdWsE05xFzkOJjVOATTDdHfClaGtmmkzdg15Czy/yQ5iNNCC+F2K4eOVhvlmMaBao
	 Qm4auUw8S+frhBZhBdy6i8DOSLj/g2/LpPlKWD26yqs1ofDwNvJuZwz5tseAOZ9R4wTQg
	 ecJhqhYCXOTL8MFSiHZh7FqzRJGpTzfEJ/PIg1ys1wjkimH+GNU8nj/G5AV59F/05K1Iw
	 KruwvSqwceTu8SZdur2Szvj8jhZBgEPXx7zMkZWGaSHrm/x326FqJdvVbrpoefMsWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288995;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AgvCbtlT8YMrABaKK2KwpqFp+7SmhowFFWB9k0k7usw=;
	b=ejXWT0zR1iWIJf0ZzJH8ChVk4TS7RRSJh6TtZyWEPVgJTki2gKZQDbp/ocfDuJ6FuzrE
	 uPm0OkWTZmtZhjhXcYVlpxqwQ8oK6e4HWgl6R8mkEwIWQi+Ie3XPrdaun3KdgybgpA0ZG
	 RRXFL/eMr1bd/KECuXWozibCgYyhq6otKJb9Ygtyehcv1ADjt6QaaUy648Rsw+6Na3uLL
	 gfZRO6XVuC8asrz1E1M6XwHMId7H2QboH0h4+zlvkBysnkI6I3TE/1MEiaJQ7oQfmIhqg
	 QrG8eJ/xz/l5AKVhE7Pz6Xz4ShGNsyvky14Rm1M/AjG2wMmk3Or7h/YOwCQ5PFw4iNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmn6P0U2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1017606A31D;
	Mon, 14 Dec 2026 22:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmn6P0U2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751E11F01564;
	Mon, 14 Dec 2026 22:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288995;
	bh=AgvCbtlT8YMrABaKK2KwpqFp+7SmhowFFWB9k0k7usw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Zmn6P0U2ecX5wi0g5btRy/iInUWhCQmcBdxCVtbxbavTJMFe7CKJE+qsmibRi4Qtd
	 fKpx/CKWXbdEEqdnS+c1q0g7WV7bON5tgH+l/G2fvK7dnUhfs9Py2sgD+qxUbNlqKG
	 V4WC9jpOdT4e+1fISsX444m/nyrUAjwFgdov+e66za+pISfCokCctUurHr+fBhi4jg
	 jJlGnCCbAVsbwRszVIqK9Mmim2UzqPCAelTFbTjGG9BIWLQFuoO0u+Zbn8Xo3qKItD
	 1J2r/cfP+wNUmgT7fpukeDlFA+zdmP1mWHxn7uE9hwv020ES64IoBmLdIEBs9Fd1SQ
	 Ac/tTzND1LgLg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:05 +0100
Subject: [PATCH 1/6] fs: update outdated struct file comments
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
Message-Id: <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1925; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5tth0Pgc79s/4+XrIlIQcKoJuKlMJC/ss+gjMxJlvP8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQR6ZeI2HSDV6HU6XU8lCCybDIEdP7zArvJn
 6DG8iEZTP2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0EQAKCRCOsFbVPuyx
 LZRsD/9ro9wtt7ecRVfk3ZNtfT9uJAj1wNM+OnM+aE5J8vHPwa37xTcrkrRErOT65hkjRuDWn4x
 +FAYd4KH9JG1NMBE/qU5A6IKCV01Ap6fx0foIT97oJm4mhFY19VzNdIjohlCM4fvslRwJNlCsV3
 PBIQ6GyH/AXovVTXr4UVsgnbtOkwmBfUme45TmTAYTKS1IsKmkDNMrr/Z+4w5f88+7YFTqU5EyX
 V/wlsEXPKjoWj8oxWin614/dZpBd/wnNcJ5scBSwzZ9Oh2qc284w/9fASpkzZ0b1RBvyVq0Zpmk
 lgtKh8JCYjibTQwLl0pgkBQw3thTcIUzmeAg53bHCi/lzWxjWVe0anLX87yRrQldzGLQoDELK2m
 ywQnEiVke8lnShmr12XI5jx7YFpb7l6rHo47yk9p8eWdsGK4naIMiMKkZt6fMezw5UqYXVV8riH
 8iQLhi4VdpxYIU3OL1oUT25FM5HIABBsNfYZtrbEqysZPo9eHFDOecU6AJ3uTfC+km65vjkXA9q
 bqGPHH7R/5m1FaOdds5GGRugJ0xhJQ0MXI8fQ2TGap2Wm2kYvFksp6n0yLEQ7cR5Ca+hPSGfJIw
 Ynbi8lfd8ics3pvXTKLmj5Hb+fOX9v7aGG3NXySAjvAb964tktfz3sefwT8diFG45thnzJT65dw
 bVLd3fZq/ffFbLg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The comments marking the cachelines in struct file are outdated. Commit
11068e0b64cb ("fs: remove f_version") shrunk struct file to 184 bytes
and commit 25500ba7e77c ("locking/mutex: Remove the list_head from
struct mutex") shrunk f_pos_lock by another 8 bytes. So f_wb_err and
f_sb_err are in cacheline 1 now and struct file ends at 176 bytes, not
at 192 bytes.

While at it, add a comment for FMODE_* bits 30 and 31. Commit
210a03c9d51a ("fs: claw back a few FMODE_* bits") freed them up but
didn't add a comment for them. So it looks like bit 8 is the only free
bit left.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/fs.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 0b638cb096e5..352fb2c31471 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -190,6 +190,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* File does not contribute to nr_files count */
 #define FMODE_NOACCOUNT		((__force fmode_t)(1 << 29))
 
+/* FMODE_* bits 30 to 31 */
+
 /*
  * The two FMODE_NONOTIFY* define which fsnotify events should not be generated
  * for an open file. These are the possible values of
@@ -1283,9 +1285,9 @@ struct file {
 #ifdef CONFIG_SECURITY
 	void				*f_security;
 #endif
-	/* --- cacheline 2 boundary (128 bytes) --- */
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
+	/* --- cacheline 2 boundary (128 bytes) --- */
 #ifdef CONFIG_EPOLL
 	struct hlist_head		*f_ep;
 #endif
@@ -1296,7 +1298,7 @@ struct file {
 		freeptr_t		f_freeptr;
 	};
 	file_ref_t			f_ref;
-	/* --- cacheline 3 boundary (192 bytes) --- */
+	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */
 } __randomize_layout
   __attribute__((aligned(4)));	/* lest something weird decides that 2 is OK */
 

-- 
2.53.0

