Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5E6606A330
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VGm9hjfM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCY0ePjb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9664810BE;
	Tue,  1 Dec 2026 14:36:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yCWdDqDLHYiF; Tue,  1 Dec 2026 14:36:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44198810B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135807;
	b=qQkmFbhHTEqxW00BD/FQFdq4tI/+qvolgOG56lVWX8MMbGJOILsEyisvONa4Ny7wLR5E
	 30XHGomTCJt8kVaBvrFwYw3RqGsZ7vibT8bpKwEAG1Br78EMHxG8STuhrNet4ap26IkM/
	 Pxy5hvQ1G0raAtyX6Fd5AkJGW/0NM88JszOMjnE6Syine/DXcaZCenMUu9SQpLLv6UywU
	 dZe/ZEouPCmE9CplV05YtV4/SxdAzEgIEeGpgMxY6o/SEs/EVs9bp3lfQmcwJa8FnscWu
	 /PXnR5lrIGu4rlfNpmdDOnZ4yCNnMw83lCuXxOCaRkByNU0zeuejL/x6RtjUqujP99w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=GhelPlMrE+9c/g412a9Xw7H40huEWKZvmYmpODr90W0=;
	b=bconYiIsMCls1Vnm7CjHEdt/rVhu2IudmDCk4O3ygbsdCHhXzhq/VD7Ia8lJMNK2OLNN
	 3rNom9x6rg3cOI985QTEUc/G4gJUYEp9jiatjHm62qUU1z8tK09cWG91r5KM8j30ZvtaR
	 7VCRTcCbUFlMrasCxAl2FiYwV0xZbnhkpdda1COv2dZiDx3gpUdwHaVGunXqcfbUROoeE
	 X+9jsn9rmWyVmVrdFQg1NQhs9j/FljsAL3UijSV4/fPk4AdB99zwo45sC1fV0Gan5Gdxe
	 K4XzHAlnE/vsVznv1QBc2dt4EgcmAdvTbVxsb8IEU8z7FKLqtWlQaNQW3F8BGF1Pl7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135807;
	bh=GhelPlMrE+9c/g412a9Xw7H40huEWKZvmYmpODr90W0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VGm9hjfM0Y4A1yvbkCBtsqUhr1VwmfEXGSWfQoAIgXfiNx0hKFHYKr6NSN8BhI4ht
	 ZLqOnJQObTpP9D8xc/9WMvXz5pHinXe1e09iJuCNfB67SEtHPjCvij+l2sJN6a82Rd
	 Cy+RQaP6qyOlPOKm68/BZHCidVdqGLyT1BYF1tXm/GIiIYc6ifGl0ysSY8qSp47GCJ
	 gefK5gha3FL6j1LwuDJcdOp74++vl7L70I+QKJBYZs5+V77pn5TSb10/irNH3yCzDI
	 /DV88/bKqvrtDxuNlWmTflpAosE17QZMl/MHyq3hidd0fpWPfY34tF30OsLbDCIDVB
	 B5sjb/NlmR0mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44198810B5;
	Tue,  1 Dec 2026 14:36:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCF8B49E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:36:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CEE56608F6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:36:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KYTUxtyrItse for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:36:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AFEC56083D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PCY0ePjb
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AFEC56083D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:36:43 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so11319111f8f.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135802; x=1796740602; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xcO+3dCIKI1MHrpSLlgJkTdf41iiQFdKs0s0fUpWUNE=;
 b=PCY0ePjba1ZYELERjMbYULIGehTJ9FbSPegujFwZPID1RH4ZFMSoQkn4qwlEehYUzX
 uJmxK2wywvLr0adZHnHW1h3EWp/Tnbkm7ZBV0gJZBgmfmqqd4GuQ/0hdtdNdwE/WPLqi
 4Znd/JdM/YVDaOhLRCH7vB1EAUi9AISpdOt51Btfju2hyf/s6Imv5hG5OiTaM7QZWqpe
 My3HMNSVPUVERSDJFPWDh0GaJ24WxmqlmuNPupUyIEgoWs0qlSGqQZUoZyqVG2JWxCfg
 25YFlCSa57RAeOScEVbUsLvm08wyvKafeyU01wPRzfer1hapjWcEczVaUawpz1ZS/+Ps
 oxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135802; x=1796740602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xcO+3dCIKI1MHrpSLlgJkTdf41iiQFdKs0s0fUpWUNE=;
 b=nSEDTtNedKy+SKXG6AxQA5Yj1wO7oaSYNriZfbfJZYq3/4XLcFlXjtf6w9KrcC7IrK
 h0nhdmeQGrYwKGeJw/4r+X6AkVl8RvSyzee9xQKKSARgTSHl/pG3OdNWPwBMXQoqg99k
 DHx5tLDhbOtYIoo3SZf1C1nEZkdqxPyoDW/44U2B+ONxOFUTvN/iv6m5sDlgTLL0BNrV
 ZF5OUDDrdj/sMHi5WQy6rqNX2uVaDJtgfkDA8tSmFGv0az9BppVuIEUlszCo/4efDncI
 akhJN0Q2OasF8z2VoNJkn7SxeoWTeR1u7BhwloF7IVRudBw3MF0IryunuUV9URDMGcvn
 TYGQ==
X-Gm-Message-State: APuU4Z+yRCY374N6cSH3JvsnxDVZgeevnxgstObyAhCBwRDvq9o0TOPn
 52Fw6NF4XfK8ovQmR8v9Y87prw460ps5XRRmY4D5OhaeW/npI4wxp/m88V0YUw==
X-Gm-Gg: AZFdTZdlsvRjY3ScthODiApSy2hSg9XNthiggg8NJ8/7Z4bRJuVk/RKXlE4GvDDFiNz
 tsgA4d1Cf1Kcgt1Lq2KY4j1UxHPvRz892GaV2VK3Yvht2MnuI3iU3hCPLZkv+g5neaVsM9pvGxh
 +LEBSWUk9mPDypZI1XSXk+IuA4ul/ym5iPoR0h+FeJWGVct03p7e/gog/LSoAVDf+jiYMnlvtdu
 SjLy9nv592sg/ghp2+/pqAfKO8cbjc3nGt/Gzw/RmxyNV+GcbiKHdzx4njs7gSabBTJTVCdppoy
 nVewpW5+1e7KeYZzf8+5bQuXH3yOSrWA9XjfrXtv1k4m58k/QGU3d3eTxtxl3A5cfbgBP+oKrXu
 zR14o3RQO3qpQikZrRyTK7RLzhZdoKYPt5uWMEKp1CrLiPu3QrjKWh51G2IElhlxVvGXS80TS73
 3l0BeaX9+soo4usbW5IlhL1UE99ccg/RRs4V+DTz1U5OSays6G146IvLJsf/FLFqULUAXbpWdyA
 uTggcQxipyUraK6uQkrWxsWFJmkdMP4ci/gfdDq4tiQQ4DI38rS/PBhIcwCJ+3c/I5aywwG6eKc
 9On9QvY7z0I8B2fmtd4cj8hFd2PpIUbFdN+NOn9Uu686VsRjn2k=
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id
 5b1f17b1804b1-4bb88829115mr781326035e9.35.1796135801426; 
 Tue, 01 Dec 2026 06:36:41 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm68577519f8f.36.2026.12.01.06.36.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:36:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Baxiche Su <baxiche@gmail.com>
Date: Tue,  1 Dec 2026 15:36:39 +0100
Message-ID: <20261201143639.4008341-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201141345.546588-8-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
 <20261201141345.546588-8-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 7/7] support/testing: add Qt6 runtime
 tests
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roy,

On 01/12/26 15:13, Roy Kollen Svendsen wrote:
> Qt6 ships no target binaries, so the test program is provided through
> a br2-external tree. Two classes cover two scenarios, each with its
> own build:
>
> - TestQt6Base: a QCoreApplication, verifying that QtCore loads and
>   runs on the target.
> - TestQt6Gui: a QGuiApplication on the offscreen platform, verifying
>   that QtGui and the QPA plugin machinery initialize and can create a
>   window.
>
> The offscreen platform is headless: no display, GPU or EGL is needed,
> while still exercising QtGui and platform plugin loading. An armv7
> configuration with a bootlin glibc toolchain is used because Qt 6
> requires at least ARMv7.
>
> Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

I already sent a Qt6 runtime test, and it covers more:

https://patchwork.buildroot.org/project/buildroot/patch/20261122202154.3606582-4-angelo.compagnucci@gmail.com/

It runs a QML file with the qml tool, on the offscreen platform with
the Qt Quick software renderer. So it loads QtCore, QtGui and the
offscreen plugin too, and on top of that it checks QtQml, Qt Quick,
XmlListModel, Canvas, an SVG image (qt6svg), a WebSocket echo
(qt6websockets), qt6positioning, qt6scxml and qt6quicktimeline. One
build, no br2-external.

It needs the qml tool option from:

https://patchwork.buildroot.org/project/buildroot/patch/20261122202154.3606582-3-angelo.compagnucci@gmail.com/

Both apply on top of your series and the test passes with 6.12.1.

The only thing yours adds is building a C++ app with CMake against
Qt6. If you want to keep that, it could go in test_qt6.py as a second
class.

Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261201141345.546588-8-roykollensvendsen@gmail.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
