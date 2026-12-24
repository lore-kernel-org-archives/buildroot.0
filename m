Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B1F606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 19:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HuUTRJdj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pztB6IH8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A04094051A;
	Thu, 24 Dec 2026 19:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sFOJfwkXO7bZ; Thu, 24 Dec 2026 19:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C161940526
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798142331;
	b=DZsn6zKkcu93lkgae/mnA1H/ngsBVypfUY/xs7+uK+ZCGQ5yzJfyPSUSKzgh6EFlSEsP
	 n9QSstnlYCmoT9xuCEML35KRVOKo4annqJoiBOOFuYJ0JfUwgL6TXxxawHsBGGjHAojC2
	 oi70R95IEamzQpvegNX+2Y9LP6DshbwAPtNwJZLO5PdZ61z10SuJrXFUZ+ZnhZcAiUBk+
	 ZvA538pTlUQnENZ/0P1Qwixm9w2DXEmOcWFU70jaFLZANzIhQqOHyPHue9KWhkpxQ1Ea3
	 Gy3weVAKzajKVtx7WQLQ/H/GodPfRkBtTURNW/zBtn/vZ5VRhIvs+xXmwltY6mY5XRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798142331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tzkI2eiAgMT9eI3+L3N3DJGUH/xq6qaiB4VlfIkAL4E=;
	b=P2p3JWJsNI/7PBM3eAg2cONF5NVEnIgSzVXLoPF9UR9HVhxeoTo0aiFpUlRrVfVBIust
	 z2XkaaTlQYbzflHlTxZm66BPiekzwjje7KMiAYIh0WcfWaCwcq6XjjUNwnTCIMx+exotL
	 LtxukF13XvxXX1+Oubw3j7L5XT7ysAv96MFnLa1HpglB+TS3296XNugkp7EiVh3c+hqPG
	 tOFPL4bHxnI61Mkd4gaFaA1O/Axt3blUaVvydnGyAS+BMdJvcWUjVSic+8timUKiMuoKa
	 s8cFl1o+rLK6q4egNZsWmtDsnwwBwJxDYdkYUKW11sTuIF1UsLUSupnPQ2YpW/JFi3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798142331;
	bh=tzkI2eiAgMT9eI3+L3N3DJGUH/xq6qaiB4VlfIkAL4E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=HuUTRJdjiHLUqb6jIhVwvzedeIq9VRu48BvQoDnZ2aoc/HG+ca4CrH05TB/WMq600
	 QdkRPezO/SSHD2vv1cA62dB77TYXBwJ2jojuOJL345UnjdCDf3AsWn7zY/9yEHyXP8
	 16tIoKGjLcCwZ/Ofen/AOrvSJ+tKnQ7S7o0rLUp3lK7waKr/fB571nNPqVx3RtOuBl
	 Ouj2/HCBzorR2OC1PQ3JeupVi4VjZSi8j5obaAAmLYMSH2PQh9V0pKAllXHQywvhvs
	 ARtyYgp2NtfnLTDQ2kJ8EepGV++s4Y4gs8Y7S6ciWnYz54ehgL92k2jwlhFJT74Wsg
	 80TlHFxVaigJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C161940526;
	Thu, 24 Dec 2026 19:58:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C41E389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 72BE7606CE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XxtPlFQbH5m6 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 19:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 69D0F605C9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::129; helo=mail-lf1-x129.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pztB6IH8
Received: from mail-lf1-x129.google.com (mail-lf1-x129.google.com
 [IPv6:2a00:1450:4864:20::129])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 69D0F605C9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:49 +0000 (UTC)
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c5c022939aso1974441e87.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798142327; x=1798747127; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rVKCogG/ls55u5svcyqryZhFAIEe2iGbdb52evB8CqM=;
 b=pztB6IH8MTOvd/S7uU1eRLBhkoqenWoHFbOU08GhE/on7UOR2LrwFW8EgSXzZQ24gh
 tZV3c998ru4HvxnSVj7k/0rTMn8zlW+klnntkuo/YurhtBv/Y4CNfOV9mlUrJK7Qgnzh
 SXrSOgSN7j0qkqtjNznCoUDRK/fVUSZWJ1h8mM/edgEak3r5v/8mK1KuTsPj1exjX2uL
 XdQqpOvH9MMz/FryIO76ozckDdUcMDsGRfNXlnjRZDy0+31k4L5Fr68ZKhcUwt6eKJh7
 n5j2rtc03BA5/zSue1mDrtPoLIvlidjlDapUBJ1AdBOeXhc6nUx2yCJGFGLwzlnxFyKn
 szeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798142327; x=1798747127;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rVKCogG/ls55u5svcyqryZhFAIEe2iGbdb52evB8CqM=;
 b=kXeEsU+WFl5hyPtaojmN6HLwFyBRsCWjMTMHSJtHU+yCSiSkZJIHQOVvwZmQHnbONr
 sAUvjmHa8Dom13hc+86pK3OAaqH8peNzo+QtDGBoxo3CWSg1EEoAGzLBB0Mh+LiJdpQ1
 IjNBgoUFgMbkTlRRzl2keeftphgDcN3L+ULKr+dPbeLmeL23+403IqxHvnJdH1wJ9trc
 EMjM1A10XqN1nCdq+wIFl9KWWdjH4qi1mT0S0/17QqAFNBj31Pt3g9gbk1a9yuYkVjuD
 zKRo4qCN+FRFHekoW1EUHuX17wGtgFk1NKO/3BZjDgLWl0F+WKvn/H+vdBXqRFKuS2X6
 iPpQ==
X-Gm-Message-State: AB4q+uEZ5sqjGQHTFPGmarly7zGsjOyMeOSDH9PxVefOcOxK806iV5ZH
 boVq010nhTiww7kt738dqWlyxQ9nC0kccgCGVkFhm/jyG/dautEDLfZTYXq+uyMM
X-Gm-Gg: AZFdTZckxaIThHKVci5ZZSrklJ96AUUuwcpLxt7nrT4Va4hHxNkrcp7NMgeKhEGTprh
 lob9IceHTKQHgPf4zDV7cGmY2EDbHTOLtWq+8FDOmSDVbhiakq0I76sG1CMTX362yycpfozNI8F
 D5/REKYgPOx5jVsOfYHgMK569p7VLvEyP8It8z0B7M1r5wv9KAvjISR8fZrpda7p9OvLlhqCavP
 UtltdxIdiFfkE4qnYXc1UglZFm4DN+JEsvt62WtgBFGp1R5l7EMt9/DMCRT3vzwHuMKUk5RyMnc
 j98fcFaVHEua1bULHc8yZc+EOq750gxv8VIov40K+86OjeQbcaXqTZBIx+GKo5y+KLMweyRQNkX
 4GLPXT+y9FaHcW9hix3JRTbJJyG0HSaivYHgoPJFaYwfIgkJPGlfQ3pTlxxqmWofZrmHnggcwb/
 QLGLywYR3NhGonDvUEby+B8K8gF1OVsv9g2Sg0681u+tFvm70DZMk/Z5wfIW7RVrBSu5WTTUQnT
 qgFrbnIHp4OMxXOn0B+La1cafHjzTq2QNMF7tkw0O9lsqOkUJNA13/K14CNFTeyjWomMKRlq8pb
 GW2Mf270QczRA9T6e5RjjIDqNpkeU9nsHXn+9yJWDZEK
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:306e with SMTP id
 2adb3069b0e04-5c5ccbe324dmr1029674e87.2.1798142326558; 
 Thu, 24 Dec 2026 11:58:46 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c5af6b5226sm1424709e87.4.2026.12.24.11.58.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 11:58:45 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 22:57:55 +0300
Message-ID: <20261224195833.1740508-1-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/4] orangepi: bsp updates, part 2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

This is the second part of semi-irregular Christmas updates for several
sunxi boards, mostly orangepi. This update suggests the following changes:
- Linux kernel updated to the latest LTS v7.3
- U-Boot updated to 2026.10
- switch to stable Bootlin glibc toolchain

Testing:
- build all configurations in Buildroot default docker
- boot all boards
- check wired and wireless network connectivity

Regards,
Sergey


Sergey Matyukevich (4):
  configs/orangepi_one: update bsp versions
  configs/linksprite_pcduino: update bsp versions
  configs/orangepi_pc_plus: update bsp versions
  configs/orangepi_zero: update bsp versions

 .../pcduino/patches/linux-headers/linux-headers.hash      | 1 -
 board/linksprite/pcduino/patches/linux/linux.hash         | 2 +-
 board/linksprite/pcduino/patches/uboot/uboot.hash         | 2 +-
 .../orangepi-one/patches/linux-headers/linux-headers.hash | 1 -
 board/orangepi/orangepi-one/patches/linux/linux.hash      | 2 +-
 board/orangepi/orangepi-one/patches/uboot/uboot.hash      | 2 +-
 .../patches/linux-headers/linux-headers.hash              | 1 -
 board/orangepi/orangepi-pc-plus/patches/linux/linux.hash  | 2 +-
 board/orangepi/orangepi-pc-plus/patches/uboot/uboot.hash  | 2 +-
 .../patches/linux-headers/linux-headers.hash              | 1 -
 board/orangepi/orangepi-zero/patches/linux/linux.hash     | 2 +-
 board/orangepi/orangepi-zero/patches/uboot/uboot.hash     | 2 +-
 configs/linksprite_pcduino_defconfig                      | 8 +++++---
 configs/orangepi_one_defconfig                            | 8 +++++---
 configs/orangepi_pc_plus_defconfig                        | 8 +++++---
 configs/orangepi_zero_defconfig                           | 8 +++++---
 16 files changed, 28 insertions(+), 24 deletions(-)
 delete mode 120000 board/linksprite/pcduino/patches/linux-headers/linux-headers.hash
 delete mode 120000 board/orangepi/orangepi-one/patches/linux-headers/linux-headers.hash
 delete mode 120000 board/orangepi/orangepi-pc-plus/patches/linux-headers/linux-headers.hash
 delete mode 120000 board/orangepi/orangepi-zero/patches/linux-headers/linux-headers.hash

-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
