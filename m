Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013233;
	b=aYT9B5PXhOlR05ZSdlzoxigHIc47NRY9yWsEXjikv0vS3fZ10t9w1ui3izAArpbdM2Xe
	 /P2fzg3239QTmeCke9NYDHZm41zUazHIVeeB0aD/72bww4wQoOq3/RCWekbQ0qQdL6O6e
	 sc/waHAM9iIZMoMn+RSnCHwCyFo8CgJlHDNkhhCfcMKeKsKMi3mtbcbbiynepRKg6MGTW
	 Mvo8SCrLDMi7Z5CGTfAfvJOm9lwET/C1ULq3DPNr4s1Q1I0wi+ON2ygKjYjI5X8EjbBLa
	 FTWUoV9PW9pHNCfX4ct+gbsA9LS0vFQyxnswGPN5P9tLoxTjtxu2esZQ2oZDExsabuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013233;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=KvpC+IQ5sEQgZ7IdE1D6ETtpWCji5IriyhwGp+3AYRQ=;
	b=cfH8oM3ho8CHZU6XFU+bRIyastlUouzrti0Z0gvxyPfDFjfxM/wnrgqdgTZFXQRDEkKp
	 F5cCLtvRWc81gL015smsoIcs/ehcTWhz4nlzqM4/gpvD9vlYNgpMnGUdyIM+jPBGrUPyy
	 R1txCzaw9yl3tsopVjW/bz+BWxFhMVs2RLLC3QG3GWukOOt3WQ8tA5TKfa+UD3uLWd4Jg
	 Dkqd+LWF48HqxAiygIg+5NCtpvBc9urExpsyen+yVsG08JRWyFNcpPuqvLEfXty2n90n1
	 QpnZzbhOqvrOyXHvByyyURYe3HpGM/PhulYWpgzSb/+WcBxVcOVckdDCK/MFQbmx8uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B242606A690
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 04:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B242606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4db3db8687fso12691869b6e.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 20:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013226; x=1796618026;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvpC+IQ5sEQgZ7IdE1D6ETtpWCji5IriyhwGp+3AYRQ=;
        b=Sp1isF+gaa6iNSlVpgPvuWSK1kbNvxTvoI2Ne/lS/zqyQiJR8TGzHA+u7b6ZnbYEYz
         QJmHroPansJJXc5JYvVHceS7hnVDaKNrjX+b4z5ZsId2WKnepZyehNc1PSguXk7bSmAQ
         aJKXCApmdLx4l3slBqZf7nYujq+8BY3Dl+eBokvTaCQHrfsoQYOQ/aPV6+lH9Xmjv8if
         ERuSCY6ShGGOPhWWy3h7cUZ7ef7B7novgIhoNJrdqB4ybq8cqN3Z7kdf9j/tD24knhPL
         UN2piUuo46PpYyFmvAOtyRmkBRfUe0Xe68rR8KA1hHugFXTvCpDnfqkQdwNoN6opgG8u
         pP0Q==
X-Forwarded-Encrypted: i=1; AL+hErEm5UOXBb7HSw6OQWwIT25zi3+1Bu4y+6X5/tXPi5VbzVVMXPnJ0s4JBPfl5HEdTqgewV+qkq9l9kM=@vger.kernel.org
X-Gm-Message-State: APuU4Z87KTcm9/NF4PfFAslA+onmrwl+SSLDiO0tw96ViEXRv/wgcwhv
	EIH3lswnI2spKyZu9UjtRAfaGQhqSuB7NPgFoU0ZccGMbQLero5+6LRFnrBiqzf22khf/kaa7sE
	1xw18pymwgcgha3ThqaGGsnGOT0k3Qm7604fynJt5xw7cLhQmuRBc2Mb5lSQ=
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6711:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-57a0cdde540mr32889174b6e.61.1796013226168; Sun, 29 Nov 2026
 20:33:46 -0800 (PST)
Date: Sun, 29 Nov 2026 20:33:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0cfcaa.3ba11d86.1c9c77.0009.GAE@google.com>
Subject: [syzbot] Monthly nfs report (Nov 2026)
From: syzbot <syzbot+list1b67bcfb5b820fc8b60c@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-nfs@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello nfs maintainers/developers,

This is a 31-day syzbot report for the nfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/nfs

During the period, 1 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 24 have already been fixed.
There are also 12 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 8       Yes   KASAN: slab-out-of-bounds Read in nfsd
                  https://syzkaller.appspot.com/bug?extid=561b859d032c8bf2fb53
<2> 128     No    INFO: task hung in nfsd_nl_unlock_filesystem_doit
                  https://syzkaller.appspot.com/bug?extid=0093d3ab8d8eb2fdde82
<3> 4       Yes   WARNING in svc_destroy
                  https://syzkaller.appspot.com/bug?extid=8cbdf9aa6c281a4e6bbe

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
