Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B9F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 09:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PIXqy3ZD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DH7dxQ57
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 596CD606A8;
	Wed, 23 Dec 2026 09:13:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id focEQkG-tPBF; Wed, 23 Dec 2026 09:13:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8665B60708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798017219;
	b=MA5SUylvuRsexsPzuBvgTX2hJlQUy7ri48dnTAPp9isjGH4PQHwyXZHkp+dIoeoWYJ5Y
	 ChasKXmTDbejJXPUbCWlahsR0JQTr1E0qiU/1PG5JL6srBuwA0TUGyAEv9v3Vm59i7CqL
	 6ooarV5QSjdq7DQBijK5TTlpZ5cY2297FeVnjzHtaAIcThGIC1JSMpzWlfp9no35oBp9o
	 CiPWN5hM42JoJskraSUv0EBjAdGzcGdfPkpRg3ptHfc4x9HEz/HELIxFt8IiQTK2cGVsw
	 zJWVQ2ewe2I37VS2jMQM0rKfqtcUE9HSfSAvtl+Bk9MK8inXmnQoGWOVvCCyRIewsqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798017219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yUGPSwzjZRP18Q/AD6L2B26hYtSWXe0Mq2aBkH1ncAU=;
	b=CWyB5BPxFYSliO3OTpfNfi0OC2DhgFEeIWaO7vrFCeuTdAnkshoGUc/KbWgS3Y59o+cv
	 cqbb6bSKLQuhMoxrZs3FFeprFQh3mpuJ85t4qf4XJVsvJURpak4lQdcEpoh+W0b/pqmu8
	 fZWLSPKGHYwZ8kF9ZsfUKB7khpRrOdzncZvYMw5xo3opwvI0Xng6U54eKz/gU4PS/zcUQ
	 ieL8rpFkWdMFNrc1sPSVT6CzaKuPeJxnKV/yAcYfJXJY9soM+isUWxx71E/jlSiRPRS1d
	 tpT8h56U9LeWpxCW2PP/nEMc+wYhqLcNF/AMjt5oyd3+x/V3OdBSXyJg9Bsspse16Ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798017219;
	bh=yUGPSwzjZRP18Q/AD6L2B26hYtSWXe0Mq2aBkH1ncAU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PIXqy3ZDQ3kHE+s0rAv3y9GpMdgv8cbAA1vofh9PS+7m+og0X5V+xFvM+wqlvqZcc
	 9cWL9oboGa+QArBMRTk+a0a3shVAcb2SpxxCEzxPXhY93aUqJB8ulN2n1Yrtueiodd
	 +7kt1ZZtVrkwnNa60GLHK4eiPwCV08mjQuIfpGvjJ23pyUHFldwosy+RFeM4JibEAW
	 LC53LVD/UU6znnacTtCzhaz5vlUqqzqNy2coOdxIvJRx7BkKvJlrc8mAoAYw28+gQF
	 Gg3wgUVFDRiUZ/vg/DpS1n4aLOgj2+JubM3/VsOdXP7SOlV8Y2zvHrJAEsuIOGUaZ4
	 k/5EC1jN+2t+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8665B60708;
	Wed, 23 Dec 2026 09:13:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 185FA105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 09:13:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 09765404C8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 09:13:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oZwo3o1S5FAV for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 09:13:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CBD9B404C1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=shirokovalexs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DH7dxQ57
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CBD9B404C1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 09:13:36 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c525b413cceso285243066b.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 01:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798017214; x=1798622014; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EeRQ/3NR8L/4NsAuvQaPJFiTat3QuHB/sNaNlxf0b2g=;
 b=DH7dxQ57qVNyO4lGYF7ICDKisKbMKovGdP1doAYd01ZKwJS5CjNwADaNeAdi8a3tHx
 5c4wxAqCZWv33vewk/9cuONyhmyh/A/hgEewMEmpaFoIG2zbA8qryYa9yLgLyrvbWqwF
 mCNFoRh0wE7sBf4Cl5IHj2dFCf12irNRIrDktgHjJdwZWoHnioCWr4XPGlYlRMLemSqz
 kRTNnkKAfhS3ml4Wwwvb+pU/85tZ+IdAHk2JosUhxKNYObmsHDc5I++7b7gsdknhQSIa
 anHrjESVQYNxBaUwUQJK43BXdfySnDXNja9vbt0pkPmh98OOk9DWkD/ZrqHFoDcRZt5F
 04LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798017214; x=1798622014;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EeRQ/3NR8L/4NsAuvQaPJFiTat3QuHB/sNaNlxf0b2g=;
 b=KhbOA+qeIWf4EEDxxboMogaCAXIfWVgN6zSFd3qjZRj/wl62lKD+1W8Ne4BRETbF8Y
 LLSOsqGCQJgjij7pTUzB56cryUsZRXaC1WgOIr/jUyH6g6P3XclCRQ30om6/UF6Nxu93
 FlQQ7SI6gnobJVmu19YUGiBLbN0rhEUcE64i35DI1qs++z2/6rBJJetHWa9AaM8OfnVY
 Swp+HUkcMMmJmI08gs+hokbrAigTIcDnCPdZaygDw4Yju9Nvo7AG9Af2HoRxAsxipSnP
 CN6hPB1pIkdFDM3G5Zvh3Fiqzh6qWqfZvPpRSR99a0cMFIAsmUvCY53YkTRRKULWtSQi
 j2zw==
X-Gm-Message-State: AB4q+uHPWOD1CBy+10XzyKJojDhu0o/mEEexb7bz1nr/DFChX1Yb56dU
 hFeZ8J33cu9lwbQlYydSsUXMLm9Gfr7aJYRG1L0ymXymUQF97TJ766E=
X-Gm-Gg: AZFdTZfHrAgRhG+Z5n2zSisFUZvvZB5d8rCKHFc8B5VlVmRZ3U37GGaS6947y9J7OUF
 tKHCkukCme6H9+0d0iRmxxbkmaH3MyMqJuBsYldg0MC9k7krMb6kohcm7oMFq7BMuthQmWFtxvH
 oKFxqIvSYd9luMGWLTLNJMY9OeMOZ1eQA3D4HOMhAO1RZRFlfr86bhRGheHDWjXM7AJOsGVuLCD
 HnpJirRTt+ZNi6ViqgFbkf/GtGQkQuDwPqgXRY1+x0jvwqA6J8bhmRfCnH6QlT8R9F45gSsJQjb
 dEJFQFPRNl1ygEutlJKTiVF4TKtrwPH0LdD/E0yAAmnEKHo77sGGYetgMLFvXY82SjPDX4GBG+A
 8xKmlYh+yykWl7YXjjouAMLCBhEwNP3Bc6i9h7K7G9gufGD/sQerUylu9gqTv+cWhDrd0yiijRZ
 n+fgkfl/+YplAbyynmjZnLuqRzTtrDAyM+1pqAQi0MIQ/4wQb/m/G7ZacUZNVv84swoTeDduHsA
 YfXhZIlVfVmbNmZ+I+riL5wKZwDSkJh8y4C6onCcZRqbo4oZZpBbDWrBGyrsO2xPMzsyaUJaiyO
 1atIB5jXZBF2YJ5pFsUPR8vzPEYKT/Ovb2qA2BmEeXcRmOqsYsSA4WCyduISKe/Tjyusp1lF
X-Received: by 2002:a17:907:3ccc:b0:c55:f3a0:42f6 with SMTP id
 a640c23a62f3a-c59ea7f8407mr349555466b.18.1798017214171; 
 Wed, 23 Dec 2026 01:13:34 -0800 (PST)
Received: from devhost1 (77-236-0-65.static.play.pl. [77.236.0.65])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a438e2fsm318189966b.5.2026.12.23.01.13.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:13:33 -0800 (PST)
From: Alexander Shirokov <shirokovalexs@gmail.com>
To: giulio.benetti@benettiengineering.com
Cc: buildroot@buildroot.org,
	shirokovalexs@gmail.com
Date: Wed, 23 Dec 2026 10:13:32 +0100
Message-ID: <20261223091332.13239-1-shirokovalexs@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179796563092.3605261.18442128221676921835@benettiengineering.com>
References: <179796563092.3605261.18442128221676921835@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [v2, 1/1] package/nnn: bump version to 5.2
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Giulio,

Thank you very much for your review. And sorry, this is an outdated version of
the patch. I was sure I had marked it as superseded after sending a patch which
updates to version 5.3.

"[v2,1/1] package/nnn: bump to version 5.3" from 9 November 2026 is the current
one. I think this version already has the changes mentioned in your comments.

Could you please take a look?

Here is the link:

https://patchwork.buildroot.org/project/buildroot/patch/20261109095712.2253246-1-shirokovalexs@gmail.com/

Best regards,
Alex
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
