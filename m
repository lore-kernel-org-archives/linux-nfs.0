Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409019;
	b=aP+dSwkOvSff9PNkYMsYAYlaIVOCsAEDNjNqALv2jJe+E/qgj9BfojkF5eW0y2X4GkbU
	 0A4MMzd/rhjQ4ZuZseuoZxxi681YJNYozyg1KqaodgekyzemQmAZ04AKtM+ZadQwDNoVd
	 7/IRDNqhrAoBRcco6KkH2aCjzSlHVxz0iVTmm8+7Rzj6EnLIL+wp0sAD3URl22f3Ua43t
	 RLsN21tP8WwI/fiR7VtY0zKaSUWzyOmSlf+me3ChUHmLwzPN403In8+ooL0+rNJYV0bXa
	 Cje54jr9Dcf1Gf6ho6/QtXRiVvqdDZtyjlxFyLow27e5WZ5jCEVO+fTw1GYJeuqs6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409019;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AYSsir/wr+NXP8siA+Qc7f++ShYIvrzTPMjoxhyLeWQ=;
	b=nidt1NGLJpgvo3Dx8CTpeG2DHt8IW5T+I4WCBX+17nsYAr3h8l1n+nJJmVmVnPh7e2cC
	 bKhXrL2l8WJIoSbTkudHJzZRF4OQQpxXWbi82/QyT50vd/kKubkdo08PPvFH3eC30jprD
	 9cvjgMQhl8fDrFEuXuo6bWWZwPGnBXwUTXhbE9GU7dOazf0VF44uaAV4pSuvF8zFaZVUt
	 fL+eWUeNwN9xKKq1rtu3oW51K75QKV8gbJXJj2Xyy1SMgm92AD/PtPBMYWbvVPsOb9eOE
	 CMyTfYjSzp1Pn6pn/P4GajokBT6gma1909+NoX4hrciBPHt42dWJ0jvNQzYvttdkSvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp74BIfp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D81606A322
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 18:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp74BIfp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563D51F00936;
	Fri,  4 Dec 2026 18:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409018;
	bh=AYSsir/wr+NXP8siA+Qc7f++ShYIvrzTPMjoxhyLeWQ=;
	h=From:Date:Subject:To:Cc;
	b=Bp74BIfpT9w3BNhhfnDg4n+4fwqxRvzeKuEnVcfaDWPlJRhqGPkEsY0qyUTEpp6dw
	 QaJ9R0UeSc/wQs8xREAOFpi++JKJhXew04cOAoyTdxSyimzHydnP8Y3tXnVq0VHQhk
	 w/oXBtpj0MVvGLGmaOZU9zoJtvSxJgWbLs4jLANQKKhCXIdPTdayGtAPDSSDn8Aoy0
	 5s2SLsaxHZlpk5sf+ugsesTyxIi9UpxGv4WKUv8cTDvSN4i22/EezjUC6GpKs8ydS8
	 dFtcc0mtTrXlF1zLGIgRfAC9Q0AqMx/yZzEiM3ocPs+FFZjpad/f1a7lkjvq8YPuMp
	 ffg+OC7iSYJxA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 04 Dec 2026 13:30:06 -0500
Subject: [PATCH] NFS/localio: complete a write outside of
 file_start_write()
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
Message-Id: <20261204-localio-freeze-v1-1-447caf7af2ca@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBN0kKKuEi1ExxoQjREiiu6et
 HyL/x+oJEwV5u4BoZMrl9xg+g787vJGikMzoMbBoLYqFe8SFxWF6Cal3TQEixHDaKBFh1Dk6x8
 u6/t+SZfnj2AAAAA=
X-Change-ID: 20261204-localio-freeze-0a96d42f2d71
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Mike Snitzer <snitzer@hammerspace.com>, 
 Benjamin Coddington <bcodding@hammerspace.com>
Cc: Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2167; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=O8EwvVofbFk0dkAWI4zxHveU+Dq9KLbjwrkL/b0v85I=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEwa1qdzChO9E3ATe7K2YhK3w3fT0eDxOUf6sZ
 lmTXFH5o3qJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxMGtQAKCRAADmhBGVaC
 FSoYD/9WXkqFJpCA6t3/6dxsCN1pyJbzemVz6xPwcr4M8XTWOmFeCiaWzu0Rwa4dCkP/uZ/c1s/
 QjeRKaX80oNQ50LyaKFr5Q24F9MfzMvZ6kcOFnmvtPfOqanYoZAkH9AY/AzDhRBbFi1Mgj+aOJY
 GXLT2Ck7lPGl0S6vZx6Y1bqDFhqQrb5rDa8BLp2Ega9U8x8h5+lCxhKoGWa61X/xZovVqchX2sI
 APn0rwUGJ/zSJYwjtYvqyHICx3/WhUAm50o0A9VvwD20xMlpKiEeNRnA8KzjNkGaYx6aigexohp
 VkvG3vUc0FoGd/oan2smet6xz+tGLJcpEqBofUXUopq44Qm59Azzb8XkM4PnUTsz6Tm2g5atl8n
 uHpcsn9MPiF5eKLWWxcJjcUHNHU6BvlhsDrbO9xsfte7aL45eYvkkpWkVM+OG70J35rwe/0r1S2
 Y471vQkMSWwWy1UN7WEVDpTuEeb10W4a4gpXaVq7ju+djHpcojYtbt/ImTvy/ZNHl9tTxKGx8RN
 ZrFqA+O+sxVi8wMs84+9iww8+4euZkf3Bg4NDUAuxg/4ohrKoUFrtBbmCQaQgtEMfG17zNq/KGX
 7sRGn/BtWQV+YnRDwX2xk+Tr+02NetmZseoyyFRhqXc3FzA7zFp+ptjzfqCZ2u6DKsJ0WNmv/+O
 ccBjdBTWmfJu8Dg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfs_local_call_write() completes the I/O while it still holds
sb_writers from file_start_write(). When the write comes up short (a
fatal signal stops generic_perform_write(), for example), the
completion restarts it:

  nfs_local_write_iocb_done
    nfs_local_pgio_release
      nfs_local_pgio_restart
        nfs_local_do_write
          nfs_local_call_write
            file_start_write

Since LOCALIO issues I/O inline outside of reclaim context, that
restarted write runs in the same task and takes sb_writers again.
Lockdep reports possible recursive locking, and if freeze_super()
starts waiting for writers in between, the second file_start_write()
blocks behind it forever.

Drop sb_writers before completing. The restart, or the release of the
iocb, then happens with no freeze protection held.

Fixes: da729ddd4a1bc ("NFS/localio: issue IO inline when not in a memory-reclaim context")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 68b24872f752..cfda82ffdebb 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -993,6 +993,7 @@ static void nfs_local_call_write(struct work_struct *work)
 		container_of(work, struct nfs_local_kiocb, work);
 	struct file *filp = iocb->kiocb.ki_filp;
 	unsigned long old_flags = current->flags;
+	bool done = false;
 	ssize_t status;
 	int n_iters;
 
@@ -1030,12 +1031,19 @@ static void nfs_local_call_write(struct work_struct *work)
 				set_bit(NFS_CONTEXT_WRITE_SYNC,
 					&ctx->open_context->flags);
 			}
-			nfs_local_write_iocb_done(iocb);
+			done = true;
 			break;
 		}
 	}
 	file_end_write(filp);
 
+	/*
+	 * Complete outside of file_start_write(): completion restarts a short
+	 * write, which can call back into this function in this same task.
+	 */
+	if (done)
+		nfs_local_write_iocb_done(iocb);
+
 	current->flags = old_flags;
 }
 

---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261204-localio-freeze-0a96d42f2d71

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

