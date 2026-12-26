Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C26E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AIpmPfj+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEQi2d5S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F9AB8071B;
	Sat, 26 Dec 2026 15:01:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gsTIfCqjxUf7; Sat, 26 Dec 2026 15:01:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 883138098C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798297286;
	b=LvCo0HweX0JEZbHWgjuEvy0XZ+PtuzPfPc0qlEO/N/By+73ihuDVp4n8zNRhu3c8f8st
	 i1+v6FsoVIvUn1HS0F7WNA3Q2KvU5ZU0vb4NMrzM8aTD1WAW3Ao4sUIsvnXiWIYCjLf5j
	 6sHiOiaP9jqkMhCk7AbWDUrjMkTbayASEu6FzpBXCNQfJE4dUdyquFK5QkJ4zRCfiFwDq
	 z0ARywVh5HjAArgrV18tz/KIWldW9tFEBget4+gWk/Bi4tsf4XzxACjx/MSmIty0/c7fi
	 QhZOlU7H4hesI7/XXdpltUxhZZDbL4TWfRJbKXlJRcLgx5nyV8nbMTrVO3lJxEscS0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798297286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ImzJm46KXeFm6SOb/6yMeFT9FpCzMXmZhJ7eCmdPzS0=;
	b=F56qVlFPtmK0OhuuvgGsQ3EKAAbG3JFgCs8VUawGpJ8hcaH7W3dpxsgwkRP2vsrETw4y
	 z1MP873BP5KTRD/43q0GKD0O7pNIX4heeFFfX573F4ngI0tp4jZDooCY14Yu3KP51p+H6
	 J3rM2ylOOmY6sHzwQto3LAc6n3RxEhm1uiDMqb1Trcnk+5QnWbfc7zsaF7xvQIceTGGzs
	 8ftM88ocyEcwcarufmKhKN5jr3AidV8EOA2z+qd5jEr4FO8rejqdESPBFrLaFrnvXum3M
	 f/7uVSD2W/SuG7jldDnktc6owZky74PCla7G5Rbd6f/FytnjkSQJ6WMSCzPlkLcCmSw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798297286;
	bh=ImzJm46KXeFm6SOb/6yMeFT9FpCzMXmZhJ7eCmdPzS0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=AIpmPfj+rEu37tv9GkG8IcPN3oQitduF4Cx34pvv15kLBosDZtRiTspHQJMMETiMz
	 1eWwcK0gV1S/50l3oXVe+QAX/HID3cflB7z1W+KD1VvGKERDZa5TodZShy4XXLST9S
	 +mnWj2A7CcitFpkXwI0+OQcMrEqQUpMAyY5VoY4v2I5NDBNdAJ4SS5OZb36N7P2LFY
	 wKPiPQAZrlBikth+fUcrgWElZmAlzqa/9tqO3rzOLewkJI1gsIQxg/MwNha1TPNKnP
	 Vxks0lhgTUoPgXXR/f9BaMkOSdvCLUcJ9mSB60Y7y69C5Sf6jiEHR3HmlNbVfVqd+O
	 pQVs5e/fPTcAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 883138098C;
	Sat, 26 Dec 2026 15:01:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B7C0E43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:01:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A980C400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:01:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ppdexBzLSrDW for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:01:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C93B240082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::135; helo=mail-lf1-x135.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iEQi2d5S
Received: from mail-lf1-x135.google.com (mail-lf1-x135.google.com
 [IPv6:2a00:1450:4864:20::135])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C93B240082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:01:22 +0000 (UTC)
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-5c568849c81so3007140e87.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 07:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798297280; x=1798902080; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b3kVpQ4DPQCBpDFfEPVlbOIsSQWtEF6w3abi+UICeJI=;
 b=iEQi2d5SzX/z3XkKH6NAj7toSvJtM9h9LsEbShHqav06aDtnWXr6q9g9OgxistPaqF
 GP6VnW/dRxLvmi0wQwYt0i1AlEd3f/M0IFGFw79gkdSEzGulaee29Y8C/np5imRoDFLI
 kI5m0w7EU36IBITSN8KJdbhav6vdOLCBxY86VaKFopAMonl1b4YcFiP/OWbjgINmrBou
 zVlQeYhsgLhPYUi+yv7CUDFrI2zoKPkZSxQwB9REvtk+5+PqMH1AgC1Hkkm38JkptfqX
 xWfu9ClH6SP6gbouXrq3NTSCTgQihFhC1ZV2M8OjRFU+MyoCQ3/zTKzyAFR1jLKPnGgl
 yPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798297280; x=1798902080;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b3kVpQ4DPQCBpDFfEPVlbOIsSQWtEF6w3abi+UICeJI=;
 b=XAkH2utks8ibPAAN5ifDXazWyLWMv1LUUI7PPdPfsjXEvBA4hOekBMuJpl0uPSlIq8
 XuCI16weJkHkiEeBuRqRKYLMkl1PxsMYKipOTDwELR1Tfk9sNWonYaft6EyAN9vTmdYY
 2rACLXcxMEidjAlHicR5LaZkEntuOfOeR1674Xq8EOB52pOqVQzRn43it8c87jV2+dym
 O3Ezkz9L7r2iLuuVlfI5QAyZG0Gwzi4l1oaTzRsJKU2uur3aSVGidKPUePRMrM/fQTON
 /NViP8gSShE+J9bTNmnO8Zbq5KVaVDBW77FZ+rsm6yTDPNzAMRoHoE5vvG39/YstShQ+
 Pu5Q==
X-Gm-Message-State: AB4q+uHN8DjpnLoGoMHpLDkLb6noYOLxyxPjbVpsreFKr7fTKO5RU47E
 61rgCmeoTl9ukmX5LsAXLH2DkI4C/NSQeK/k0l9/y6pcOTylAHGdBKQz70d5nG75
X-Gm-Gg: AZFdTZfhfbz9J2J1togcq1uILMsTp0OhkflCAirElPtYl2OBuW5C2ULIM+hYy1zI0S1
 07ndX0irvmBBd/gRe/I53c1x9jro6jo9kQy6WTpKyBl+4WS63mDhEbt02oQZEbqjHRIYJVmjfAT
 RPpZfIQjcpUqoiMMFVctevHdAqx+YChEKDjVhXSq/rf6a12oi7ebU/JLUWWvIosIftiwATenMSS
 k5V8mDe79tYGCz3/YRs4k+B3/TAOHEWrCzo+CKFNbtpDMB+mmPHjK1NuV9qaLzNqGeE3htJsIxR
 8TGq1E03QXIRVw2WblsLnm8wt8PQX4cc3LBTieWvP7LyGGJBDdwA10gxZLx2YXbAa7W52Lv+yjr
 UO/X1KnTbLMaVAELWraUmA0uEIKWHXcKIo4R/38uYhqJaC1hbA51r90s9AcAYRYRNf2/adym1Hc
 GExiPVw84GKe1wXiOBlXC1ckXjQF743y28/bvYIaP9g/x/HR/cd7r8oE8bMwID2GA5WfUmOULXe
 +lIiTNHnz8+Lo6sz3wsxlF3ErXphaV2n983lp6OtXGeZDV5fggFoDoZpDrTDvZSJu9Z9paOO0an
 tjo0zZ3TDQTZyZTmQl/LKOVkHjTdnNaDP5XgLgm9ThLn
X-Received: by 2002:a05:6512:15a6:b0:5c3:a4f1:2509 with SMTP id
 2adb3069b0e04-5c5a3d01f1bmr2434109e87.20.1798297280238; 
 Sat, 26 Dec 2026 07:01:20 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 38308e7fff4ca-3be4b27baf0sm52580641fa.16.2026.12.26.07.01.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 07:01:19 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 18:00:03 +0300
Message-ID: <20261226150106.543819-1-geomatsi@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/2] orangepi: bsp updates, part 3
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

Hi all,

This is the last part of semi-irregular Christmas updates for several
boards from my watch list, mostly orangepi boards. This time BSP for
OrangePi 5 Plus is updated:
- Linux kernel updated to the latest LTS v7.3
- U-Boot updated to 2026.10
- ATF updated to 2.14
- switch to stable Bootlin glibc toolchain

BTW, it looks like RK3588 became quite usable with pure OSS BSP.

Testing:
- build configuration in Buildroot default docker
- boot the boards
- check wired network connectivity

Also I trimmed my package watch list since I am no longer work
on WiFi software and drivers as well as ARM early boot code.

Regards,
Sergey


Sergey Matyukevich (2):
  configs/orangepi_5_plus: update bsp versions
  DEVELOPERS: update package list for Sergey Matyukevich

 DEVELOPERS                                       |  3 ---
 .../arm-trusted-firmware.hash                    |  2 +-
 .../patches/linux-headers/linux-headers.hash     |  1 -
 .../orangepi-5-plus/patches/linux/linux.hash     |  2 +-
 .../orangepi-5-plus/patches/uboot/uboot.hash     |  2 +-
 board/orangepi/orangepi-5-plus/readme.txt        | 16 +++++++++-------
 configs/orangepi_5_plus_defconfig                | 10 ++++++----
 7 files changed, 18 insertions(+), 18 deletions(-)
 delete mode 120000 board/orangepi/orangepi-5-plus/patches/linux-headers/linux-headers.hash

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
