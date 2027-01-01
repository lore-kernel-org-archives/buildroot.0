Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F521606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NDTWADVw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21DEC608BF;
	Fri,  1 Jan 2027 16:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UJzRpqJqgzau; Fri,  1 Jan 2027 16:42:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 59261608B8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798821757;
	b=pucTkkBc2BdpJEjlBYoFeggShRBtPJQS7yNc5xJkue+dvsadKm48XLv/8aLKEGBoFytW
	 FJ2zqi7yXwE8nN65G3D4vFCpCJ+uzONbv/7oEHLLWAphB2Y/0QggYu1MafaP0/Tndc6I7
	 C9ONX6ykjJjSml4VAF5TJ1aOysih1vNaMtaW3NVR5TIjUT394V0khTzb1zYk1F3oPJWYr
	 V32Gs74TXJ4766lHUhbLb2LqVbqnFbIbYB0d4RK0xtj6nLlg3HCTHuN86cdYKvgZeE6tu
	 RRGaEfQiOoKyb6NJTSO9r8nF5xujZKF6/uEmM6DDu0/budH2s1ZKszHfKspUHjZl+/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=ZvZfMgXCNQrlzN68+dQ4whLr42UqUNBeR80fGY17MgI=;
	b=Yilm917+XBTbtB42pdH0rko74midwX9hRspYwLL+vhlOc1Ut/Jo5YL9R+ZA/lwe5N64m
	 hf0fzeMh7yvVy8fJWX0F8kqcu9NdjkH8381uZLoi9LsFzVN9mPp+GiIigNRhCEefMJGMS
	 ucY4gJUu+J9+eYcVwSosQ1oC5A3sVfivj8KwLOzha1s5rnS7jODJz8T7DjC2ggaGyVyaw
	 w8NE8+N8pekEt8iaHT1oaTVR3lkQogWcvKuU1c8avdqJJ9BqptyXYe3n4SqbQQSuk9Iy7
	 80hSASSkTNRxYBQ83OWedBGtlLbz1+8ggZwj9wijgZ24o2N3fvjoI/XKDfzbEpi4/yg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798821757;
	bh=ZvZfMgXCNQrlzN68+dQ4whLr42UqUNBeR80fGY17MgI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=NDTWADVww1g0dgeArxOhuTty1y4h4QtUl+IlaX9fVHGJ1xvDfjJf+PqrxATeIDP9m
	 +smvYN34b2on89N588qwVmH/JxR1O9woAUlzykLb6D/Cp09DRradn4oMPZ6id6x56Y
	 E3SC7O6T1h748KP4NIxUHfofMS5/0IR7jUaspGBq+WsMHnWxrAs59VuK7pIemlcsFn
	 6LwT3OG8gGq4xI/V7wAietVgrXY/BgC/uq7aIEuCfjm5PcAieJNyuiCMBhX4ACbH6y
	 PfKyw5Ucq9G8N4SMk7QY9Ly+1510TZ1QEMPskt4cpu6l39rUuYI/VDnhfFe68Jd1L8
	 L9n/3K4CCr9Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59261608B8;
	Fri,  1 Jan 2027 16:42:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E9BFA106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DB53280BD6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TX4tUtJuMu-D for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:42:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0809680845
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0809680845
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id DAB85C63441
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C678C608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 21C0911550051; Fri, 01 Jan 2027 17:42:30 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 17:42:25 +0100
Message-ID: <20270101164229.1297905-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 0/2] Fix some cdrkit issue
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This small series fixing a corner case issue in cdrkit.

cdrkit is not maintained at all, so I'm wondering if we should keep it
at all.

In addition, it's a narrow issue: it only affects ARC750d, which don't
have any atomic instructions at all, and therefore require libatomic
even for 1-byte __atomic intrinsics. But that issue affects all users
of libcap, even if it's only on ARC750d.

So even if we drop cdrkit, the issue might still exist for other
packages that link against libcap, just on ARC750d.

So if we wanted to ignore the issue, we would have to drop ARC750d
entirely.

I'm open to suggestions here.

Thomas

Thomas Petazzoni (2):
  package/libcap: detect when -latomic is needed
  package/cdrkit: use pkg-config to detect libcap

 ...odim-use-pkg-config-to-detect-libcap.patch | 63 +++++++++++++
 ....Rules-detect-when-latomic-is-needed.patch | 92 +++++++++++++++++++
 2 files changed, 155 insertions(+)
 create mode 100644 package/cdrkit/0006-wodim-use-pkg-config-to-detect-libcap.patch
 create mode 100644 package/libcap/0001-Make.Rules-detect-when-latomic-is-needed.patch

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
