Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124121;
	b=xmZHDtL3aMDOTZR4n2KSQlpJ+E/WqSN6k5ObWISg90kqayqzi+yVGDZBaLPaFVj107y6
	 Kk57vwyZOXCE3kc1NGDKb4I+ACaJxDT5f652R3l//xMBJILYHv8NWMrHmGjBMExOFfW7v
	 nMzMT2twZvE0epoAcSOsGESZTgp8tKksyHBh3tvL2qvtbRS1Cy06a7NUga8hWkkl3cU0w
	 h3fzGM6SU6lTM8Eg1/0EavGaMOnEA1szAPgBLX38NQsSFKYC3o+BGin15AhBb2Vq8wehI
	 ZtfVVCam44A0w8cLQYgR5Sgmt6lcuykiCH+X2kB7D+Wx7alCu3O2gkSLhmrd7ti1OgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sqw1OEcDnLlURp3kmQ3wpZdV2ihuvHvM2lPJi++T1LY=;
	b=y+el8h+VeIJzNnbLxz7M7mD0n41NxQzCEzExI0OhLbHRUcO3ilOD5lIb3VJQ6WXyE9i9
	 T83oZ3SOwLVhgATm4uqAIydm1uGNbZhZ9WbRN1HnMzLh4AX7tgLU+cQjc7ejCl+WGjNa7
	 mBQbw/IbrwwNntEaXN/G1l/tcZCnD7hjCRMjQkUXGVizJ17qQjXPCHM5aeBcFc8ohFR8a
	 7mSbgs0io+WMNopA/6kfcChTByV0xlqqKfjqQMZrO3lbGGSURA6tr2Hf8uq5WxrQk3Qze
	 KjClJnxQWnngXOO/Zi5HiebVXXwugPx+MvmhkUjvysspllP21EgyIuCk+PhYXOaJQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EMjKmkvK;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC36D606A325
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC36D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EMjKmkvK
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso143275265e9.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124119; x=1796728919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqw1OEcDnLlURp3kmQ3wpZdV2ihuvHvM2lPJi++T1LY=;
        b=EMjKmkvKe99raccnpJwARuYg64IpYq172xuH/g0iX2eZKQbJGnHQRNz3m6K+vfVKDg
         rH/TB0mc0s02RgtmZDHTBcnASLx/N5j9D8HYF3mrM2AlUOjh1WOCbhe2K8WzyBjdZhSI
         v3QMUZbhbpGRd42gh2LkFG1nSuf9JTatlyqDGksG9gXE71Ayilme0VGIJjuN8aZhEmaG
         lD5FGbaTsUO8pTS+KSoA5/kBRM9AmCkJHZoG4nmtYdmpjV0Jo9cf8d0Bg5/GGkULBoi5
         S2OVfoSXXipkv5FJkJRqsavyoYVO/rdO1bg6aWKTK8b47qtG4+f0bmPQq4RcFxtS7uVz
         3Cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124119; x=1796728919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sqw1OEcDnLlURp3kmQ3wpZdV2ihuvHvM2lPJi++T1LY=;
        b=v+zJvqDaLQvgRJCJSgfW/fY04iyP+ITrdVAJ76EMxFzKLKjSk8s9FNmDs8aM4/EmPS
         nd8+JM8ahfkA3P7r732LzL780wqvN/AQm8t7yzdVi2zt2k4u7UUvqsLmgREHv/dtaDOt
         x7mFawJtpWHulo9wwxFGo4VyWOzv5/ScXb3xs8Qn0WYbdF5Fl2YY4DdtUb7Pkt3rDb5G
         0V2QfmX/nLV2jHRIWB3uvYSa7GMKdiXCRgOdF81lgrYwoLeJyR3ZM4yXO2LuSbY6pQFN
         52rPnTguU4H2RORvn4hyjXrXAmfGBGj0y93J/z9uLRBBQ+npuq016hVngCAOsUzJWAfj
         aMSg==
X-Gm-Message-State: APuU4Z+vvdPSl1CpGnfIhPygbCX92EAbodDHNcNo0N5zxJ7gSCagevxe
	hYhd2r2KbUBhVmFVdMki4sxtxSN7mKgO8t6BbBLTw70MnjST+nh26V1jqkiLcMOPLDawjipBgd9
	Sb2hI
X-Gm-Gg: AZFdTZcHZPeDSS09myXNU6QCFg8A5uqJ16agbOSnxk+t4XVe04sb4VxxmExXzqHCp5W
	g+K4Xh42co/HmIkN2+QMNPAY2yU0yGNE1a323mL9HyhRIQ2BIOVxj39ycQJpvLE1YhRcVlKqiub
	GubRS7mW2ClcGgQ/qMBWLKzpIM9SbMVx8bRmFSK8a5JC0VGeUqsSKb/HV5NuljHsyJO1gvgl3Bc
	6GzHUjMuCozkmsfyeja4mR+PIjRgJHRwp68l5tK8hThz09E+tfF3CRSHbK/el+KGWWRgxvxP15i
	4iE79tyAHEx89LyIX88DUVm44ZDULH1cxRo1IKCUB+kggJeCqQVUCEdiKAHs/yOHCGeZ9UyiMRy
	yhoLzxly5L5IUgoEwkNqsLjN7KV9KrjW3VRYVfgtsSO3/YOf8vkvG7cJlkgtLlsrhB8ea9KV0Km
	CTysimOD35BjQW/4Bb31CaSCZuvQ4SLPOEzFkNiWTG6qbgMj9lxYSKHJVl8g2C0IcRMn+oa7tx9
	zbzNgjFUvS0XVPrZUdkW9WrnuiXPsvXiD3kEGnWkem00IUlzQh1fL0YqKjjo0Sdcg8m6PkgA8bq
	RUFrK4rbGsHXScyYtTsqwC2NWzZ6EaHygftZXuT1dTgFPUXS4T5cAZN2Jw==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr854267815e9.30.1796124119219;
        Tue, 01 Dec 2026 03:21:59 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:58 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v2 2/6] task_work: export task_work_add() to the NFS client
Date: Tue,  1 Dec 2026 12:37:15 +0200
Message-ID: <20261201103843.2855815-3-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

The NFS client is about to complete O_DIRECT writes issued from io_uring
by queueing the remaining COMMIT/resend work onto the submitting task
with task_work_add(), instead of bouncing it through the nfsiod
workqueue.  NFS is usually built as a module, so it needs the symbol
exported.

Export it only to the nfs module rather than to all GPL modules, as
task_work is a fairly low-level facility and there are no other modular
users.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261201162835.FD9ZTWyI-lkp@intel.com/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 kernel/task_work.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/task_work.c b/kernel/task_work.c
index 0f7519f8e7c93..3c7bf33420fbf 100644
--- a/kernel/task_work.c
+++ b/kernel/task_work.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <linux/export.h>
 #include <linux/irq_work.h>
 #include <linux/spinlock.h>
 #include <linux/task_work.h>
 #include <linux/resume_user_mode.h>
 
@@ -100,10 +101,11 @@ int task_work_add(struct task_struct *task, struct callback_head *work,
 		break;
 	}
 
 	return 0;
 }
+EXPORT_SYMBOL_FOR_MODULES(task_work_add, "nfs");
 
 /**
  * task_work_cancel_match - cancel a pending work added by task_work_add()
  * @task: the task which should execute the work
  * @match: match function to call
-- 
2.56.1

