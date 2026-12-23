Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F60606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BOYmPkVF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDOaIgkP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0AED60AD2;
	Wed, 23 Dec 2026 10:19:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1_VgbHeciqVp; Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE4CA60AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021154;
	b=p9OSS7rmVS+46e0keNyfC2mAkAmhrHlQMEfkgLlKUrj6KxfH4aJ34DDSnQiHMaKRMf7v
	 aR8EvU81Z4Ru2g2gyqlkGPey+L664A+2uihOBN/2d9qzXJ+oF65LUkdnRwhNYy1dkNKGp
	 3OXio7nfNcEz2dUaBLXIQVcfUUZKU/HN94Faigz+qo38j8t+zXoQmYxQmePiI6WLVSaNW
	 XnAeSHZoXxzDSsW4M47YB9HTVnZgIdy8j6kzr6DvrEkx7v23ji2a+esj2Whk4oppiXlwh
	 M+Z3u6B00l1TJfjhT4qL4F24HpJrwCeeDAmCxovvBEwPs9T8GLuoQk7m54kjQgMf1pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vARx+helWa5Xewa0o6pukzkUGiif6Br4ROlmrNGELbE=;
	b=gC5VMZT8CxYosaGij3mQMXN6U/9OBi6iJ8C7QUmPC8L6/jYUIRD47KS4s5Sk6h8RNScP
	 R1dhnjYybgg7py7dEvfH5rz8mcu/ycTWBubtQ20vBIQQLAQyEggVQrAKk71Vfb12Iq9IS
	 iJtEOKKACxyjoPe8q9J9yAFbuf8VoO4Lc1diKYuRVDvwsqKOSKA3EWDKM2YnkqZTkTDyj
	 qcTTjK71FqQeDYHj+AXfdXQRDGTrbdwgLddGSijO1JQ015kseoCwUkwf6IVY/k1t+B463
	 9cH9TNpZ99DFn+RtH078RHOnYdeonJ+kZBzOyAVeEHTCY3hpVgWnRhSr4py0dGBuIbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDOaIgkP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798021154;
	bh=vARx+helWa5Xewa0o6pukzkUGiif6Br4ROlmrNGELbE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BOYmPkVFvPSQLCRKLYfeOFXwcfgTA7tIK4qcGlRKiHJbBHMZiUJ99YDaGQppeguQ9
	 D96Wpdci4DzqHpgAU8y2E8GDNy1OXaJLz/ubmONaMR6pC1CvUPD8gFBPw5GXdFcpnx
	 zXi8Llz6gKokNOQTfbAEh3RfXaUGF9Q5qYdJa19/VLy/rk5JWAAjpWL5G6gf8TiMo7
	 ZI9aYm1vuq7YYRhZIWNQeG/NEKUTVKcfNasGmngny3rB+GmlXUa7qZQZKM0BBKqgtG
	 AnM0aSiAFCfJ2q3vz2TInOOTs9qeemOPga7ZoROJHuAs5ToBsEc5diMxqecPMsZUuW
	 DHpzv9wmK0C/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE4CA60AB0;
	Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8244B75
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6888C60AB8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VKkri96hw1Jn for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84D7960AB0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VDOaIgkP
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 84D7960AB0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:11 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so15496995e9.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798021150; x=1798625950; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gG1/41fwCsCaf1yXqHoCAjF7YpB8dfoymhNXoILqHP8=;
 b=VDOaIgkP6Cw23Tgf2GuoO63VkntujptV56/SbumQzGq/sQ6XTjJztXmRW+koYT6lik
 9ZC1G8s7c2vacvVJj4lJzQXzbeYl/llNe7jVURZYRQrtFwhjCo9HykJnM8R1JK17yR4o
 U0vSQ5PEhhaKDLZ33RgwkrOetXroQqEHCK4zW2OdoxYjb4w8AlZINQLWNFobQaFfGbXv
 EyZUCG/NSKhikSQZoT2Hu2ugJa6KaGpNmFaOtvp7qbMgeG791YPFxs4tnixU9a6Alq5g
 Q2t263jH0Q0YWr5Rsq2XC51lDAFJOE4uYRLryndyrq0E6TQ+eiMyk7EiL7cfMaSGcBji
 uRlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021150; x=1798625950;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gG1/41fwCsCaf1yXqHoCAjF7YpB8dfoymhNXoILqHP8=;
 b=hDKe247wwfb7+bSoEb7+3IRxWniEqzDGA13Ue7rEm3CjVEOJZj0ru4aaA/jhZrdAQ1
 XV5gxjDqzen5eJZBy7CFLM/53PcohNFfEMTbQ4SbofiMpjY2Y0hKA6DLPpHYxBrmAm/Q
 5bo2+fL5mYoPri2OlMbazH5T0P5uAkenjqpgJj84wm6yLvrYqMRdPZSfRSTXhBuNsSxf
 m8Qe6t0rB15SMJhzRU1QRZN/bFqw7+LVOhXYazzdRibFA09YhD1BPUoHhQp8Toq6tvPk
 0XVLvaOCwhzCUlzRE8bXuOL4zYiMa5i9ZSDeigNbW7K/5PUDkgxZsgi5UKeAJJyweE7V
 aiCA==
X-Gm-Message-State: AB4q+uGpQlAJWMIA7/1AjuwR4W5AgI9lfGifXJ6hLy/Oh4KjBiPYZvyA
 JHyCiAmMMog8t4A4RDWd3Pvt9ZmswhbIPihUmL4JBd2x7/+8cL1dtgqiOjE7j/sV
X-Gm-Gg: AZFdTZcWqJt4AepoKnYNxWKzgAeK/JEcLQ4NIYJKv3IUl1e8s2m/shtzA2onZ1OZkLR
 pQd/C7ZKQW+UWeacRQLPv/MbZnEPHT2NPQ18B8UlbHPKeDMpUpuxvp/Hb1XNJ5kY/bse/HheVRk
 MGWFRU5h7AnDw/1D4G45RqerTU5r5rgqYMJGbnflqMit4kDDlbq6yqqgNGERwxRgyptXtcit6Py
 Vr56orLt7ud6RnnLlCoLeYuaEFP2QyvWgToGSq0f/Zomqcu32XNxnEYHyRRZ10reN5i4X1DbUFv
 Nk9/zO+ILjuSeLAShmb0sk1ymmfdQoneCxdaIlcq7osPDe+13KnieFkpLSy0s3y6figNFvMGsDp
 wrVNFYxk/9xA6LqZrI7bf2xClPkixrqsrGL69EoMVk+ZqhKq9KvqSyX23h82jeYVyMvEjJOqlgy
 X9sIQ78nBoYP6wY2HXOhC479noZayPl1rRRJHIte9ufv7Uh4S8AugcDC6XAXHMQIabH3vvzNhxs
 P+PWQ8gNUl61rCoDFOuodEOO3DwM2NVksp+pFcMHbIK7jVcuYDRYFiAGFBwEI7BSInNtanjTPjW
 QOHyubLxlWf/ei7dv4l92v6FU8jdtSQ5QCx1r2qDd05bpbnN1OpOEtSonRQcEQzE2JlBvbieN3W
 IK+1DsHpGiMxqygkVD+PZbID02cf+Cpwy1makG+LCcx/sC/tfp8isZB7gLsxbV8bu4lizud5cMF
 e2JQE4SBO6r6l6XD4iNw+ACZsoyZgj8dwgOYoxZXt4kTTpNvqpaLNe5zPtDGlruU1gSMn40h+5/
 nA=
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id
 5b1f17b1804b1-4bdcf89aebfmr63842145e9.14.1798021150123; 
 Wed, 23 Dec 2026 02:19:10 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm359871375e9.12.2026.12.23.02.19.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 02:19:09 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 11:19:05 +0100
Message-ID: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/3] musl on PowerPC SPE
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

musl has been disabled for PowerPC SPE since 2014. It supports these
CPUs since version 1.2.3, so this series enables it.

The first patch fixes an older bug on the 8540 that I found while
testing. It affects uClibc-ng as well and can be applied on its own.

gcc 8 ignores --enable-secureplt for SPE. The second patch only enables
the secure PLT for musl, which does not work without it, so nothing
changes for uClibc-ng.

Josef Schlehofer (3):
  package/gcc: fix double-precision math on PowerPC 8540
  package/gcc: support musl on PowerPC SPE
  package/musl: enable on PowerPC SPE

 ...add-the-sf-suffix-to-the-musl-loader.patch | 35 +++++++++++++++++++
 ...erpcspe-use-the-secure-PLT-with-musl.patch | 35 +++++++++++++++++++
 package/gcc/gcc.mk                            | 11 ++++--
 package/musl/Config.in                        |  1 -
 4 files changed, 78 insertions(+), 4 deletions(-)
 create mode 100644 package/gcc/8.4.0/0005-powerpcspe-add-the-sf-suffix-to-the-musl-loader.patch
 create mode 100644 package/gcc/8.4.0/0006-powerpcspe-use-the-secure-PLT-with-musl.patch

-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
