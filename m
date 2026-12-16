Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454246;
	b=gvxiYZXtFpwesBJHrAQVwp20uGgMpfaqsOU7fbpkrqlpdxHhbbEWqrNYLVVLWkypOjd0
	 7pY0Y9kUMf1l/dRxSxwyeHIHzpWbQZ3nJjatm8oF2cmywGFhnSaX01zr0bvbpkb1bk0As
	 2oUtazeEHquPM/fi5DCVBVlqwVZvkDGu3D27fCQygpcihY8nAhg9ze8ItSfB/ETskSux/
	 4eockjjt+qYmHczmMuCEn54LKVKxLgezd0a7zgd5JdLzfoKK8A6hMhjC5Z9TPHOLZ9f1e
	 m39QIk28lhsU0V+w+M7RUuZu/CB1rPWAXERXvh3+bm5pKeMioG3Sq2nzuB/M8+6ivbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
	b=jiz3ZFq+pNi52C0sNLnOb2RKhaA9BkiiXCI9ikVJj+aSa4ArMMR6p5NBW6I5PRX/Y2EN
	 dimO32UpH++ZICSx+N9DkOlCgLEDkh2png6hURvoFgaEV3dL4ed4u+zj74nY6A/tfuzxp
	 s3YFCQv6SlR5wprRbqQN98AFeOgMkTSsTj8pjqurwlxDPM7zG00Yrx42gznzH5L/1jGz2
	 WE5wb4542eGzQ75/12idou3mCYEo5tSON32AoJUaGhougE4o0H3VhhfLZV9/DjzlpbVTk
	 LgaURp2Q872h331AHNRAdoOh+Q9XJkMP/Opmxk0fDiLTkzt8tbkUB89F7TQxchVpwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhvNK8AR;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A478606A32D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 20:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A478606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhvNK8AR
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so15256a12.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 12:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454244; x=1798059044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
        b=LhvNK8AR6cQOifk4k4pqimwfDz2PAmYcAzjcoyA2nF7adn5kcb/I+xFwsuB4Xd8yTj
         7bIeSOcLHxwzcaH8PyPxMBviZ+1s1ozui0/MDPoVYauiEb8Vcf9uWJ0dJ1JOfqnBdVvJ
         xY5hDZdmza1IWdhdKisxpU4G7vtiyCj1YgHYe3KlfskvOS5qkeQo3TqpVWrCP7Nn/pcR
         uMezZX/uh7QbdWD/PIOCKBvpaY3i57O81EsYUVlb+W4qvVcPOwdj1eA/0hAmMm5PiQkB
         4t9kzUqn6xs2kQ05/Ze2WjNQV8ASS/b4oZOaNoCC5UDvylUoTa9JWq9xZpD5vyPVpil3
         BTiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454244; x=1798059044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
        b=1iBZFISCYua/bEN6sc3dd/VrGOOAUHQTchwLqJqUpheEg8rydOb0zh2e+3CfKULQbG
         UkRRwjQ8P4CNdBSg6ndzxtBuu0jnLtXF0yWUbi168sCKrQeBpuzexWav8ZTRgVqG2cUG
         FEpRPAYTxlkxqP4OVZYQkoEpeNFF2tK2/6vUcegq5qPoEJd3BajOVjskivtaxq59eGsI
         M6i90Q5SfPJvcZqnhqAPP2CcE+RgogmcEvCbLQ+f41cpa7lVk818v8nRlVDDS89NgSV3
         W1ZrpjIOWXqf8EA9xvKcXuoS0DQuUxuWGzXJ4KutTiviliHeAB8QF9wMqqQyZhI0TMw4
         w5aQ==
X-Forwarded-Encrypted: i=1; AL+hErF5ujawR9nuJhUulSFA14Ua+odojtMZWeogmMIcOCBoFPjS8sKWDuRdVicRC/FwN5VVmv1/DmHcz10=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr2zPSffg+6Q8RnJn3B7klNIR6brnl6Mr4G0a0DHuR4MzT25uw
	vW66RwvcCrL7PqhpgIh3+EFYZ9k/Jvy1ZFwbOsv7QSkqawO4ocaTiWqHO2wP
X-Gm-Gg: AZFdTZenr7dErev27K0Gybnh0ZtmOkJgWQGl1XlYdVG83rwPtWV8ae3EZGDYmMdDLlM
	xmC2JB5frHTKMHaksH5dxGNQ2eGqmA9qjOOjY5lv6WNNKLu+kphudQBj7JT5OE9rhFRihe8g1mZ
	FIs5g8XmpZ53fnBYgV2REBCO/1p3Y7anR5tYJPjhsp5UybElnpwfWboZzi1jqKtDH54dU9oDgOE
	VilmgSHBwyLw87IqYX8p3nllbtaHtIV2d539EDoETwf9jmgSX/+RPpPcr7ZFdKjqnYUPiVi8Ibr
	MMz07vZdHaArHipp0T0kuneMiq0LIkdC8xQjKdJKD5mQkjbddhopeE1yF2CpAgJeW/p3G0HpRjM
	zjsOVqnrROGvD9TYZVyVmIzun/8SfKBSE0z66eovvMLwW266ubOpDdyJuAbupbll4Pbeqa2bo10
	2wksO47TEEK/qg9o6cYBixeAE9Hgi0596ez3mtEO6jaxyD1wuqWC17/NcHZjbJvLHfg3FwTO34+
	1IVBT4dc0TPYE4dshCTBshTSgZnHVZ0pqBE52cWN4cjMQF8Al1D9LKjWQfsVXGJadKpCXhZSqFJ
	ux3j7qQhoGZVkC19Pf5c6NTOvbnFQquJhfBry624Kz341t1r8Ga3+nFwYGi49HiBFeFYRmLTnW2
	Jvp/uHNg30MsL5rGPvFluFUS/jmmiVIaJHBbL
X-Received: by 2002:a05:6a20:a109:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-4285f899139mr3562121637.26.1797454244400;
        Wed, 16 Dec 2026 12:50:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm4092001a12.4.2026.12.16.12.50.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:50:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Simon Horman <horms@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] sunrpc: Use rpc_release_client() in rpc_clnt sysfs show handlers
Date: Thu, 17 Dec 2026 04:50:37 +0800
Message-ID: <rc-900-20261210-vc-488-5dd97499df94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rpc_sysfs_clnt_version_show(), rpc_sysfs_clnt_program_show() and
rpc_sysfs_clnt_max_connect_show() take a client reference with
refcount_inc_not_zero() but drop it with a bare refcount_dec(). If the
owner drops what would be the last reference with rpc_release_client(),
e.g. from rpc_shutdown_client() on NFS unmount, while such a read holds
its reference, the owner's put leaves the count at 1 and the reader's
refcount_dec() takes it to 0, which only warns and saturates the
counter. rpc_free_client() then never runs, so the client stays on the
per-net client list and keeps its transport, parent client and sunrpc
module references. The files are world-readable, so any local user can
supply the racing read.

Drop the reference with rpc_release_client(), as the debugfs and
rpc_pipefs readers of cl_count do. Removal of the client's sysfs
directory is already deferred to rpc_free_client_work(), so a show
handler that drops the last reference does not wait for its own file
to be removed.

Fixes: 88efd79c3f1d ("sunrpc: Add a sysfs files for rpc_clnt information")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_SUNRPC=y, CONFIG_NFS_FS=y (object only, no new warnings).
Not runtime-tested.
Independent of "SUNRPC: set sysfs back-pointers before publishing the
kobjects" (https://lore.kernel.org/r/17858404-B0C8-4FF0-B3D0-9320DB4DB8E4@stu.pku.edu.cn),
which fixes the publish side of the same attributes; the two touch
different hunks and apply in either order.
Trigger: any local user reading /sys/kernel/sunrpc/rpc-clients/clnt-*/{rpc_version,program,max_connect} (0444) while the client's owner drops its last reference; the teardown itself comes from root (umount) or kernel-driven client shutdown, not from the reader.
Found by our LLM-integrated static analysis tool under development.

 net/sunrpc/sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..5d7dca043b77 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -108,7 +108,7 @@ static ssize_t rpc_sysfs_clnt_version_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%u", clnt->cl_vers);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 
@@ -123,7 +123,7 @@ static ssize_t rpc_sysfs_clnt_program_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%s", clnt->cl_program->name);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 
@@ -138,7 +138,7 @@ static ssize_t rpc_sysfs_clnt_max_connect_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%u\n", clnt->cl_max_connect);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
