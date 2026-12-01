Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0505606A322
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M3biaMKn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QImnQ3Me
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0F5A810AE;
	Tue,  1 Dec 2026 14:35:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ABvK2YQX-SMm; Tue,  1 Dec 2026 14:35:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 667A9810B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135754;
	b=JqCL9ufvJiaPH6wEIWB7sCOyrKnFmTIY2/vbyi+EbNZhBptZWfrDx2vU7Dp14UlbIqX9
	 OAnXttJOlHcMLXu45KWht/NNpprmrG+hPZF1dHlTj5SkebbRgNNYrpkUbM/8aLX433r2n
	 QL8Vov3MRSd+aJcOfgZhY8bciik5EXLAHTlkEzV9PNpM8M4BhGXxF0CvfRT14Sz9LMg72
	 avWTG33ZLbIIE0uVp5VdTKwy/+qbi6WIFUPeTk/zfoTHVAnWxwHL/vFUEVbnEq1LKJGRK
	 kl8OhG3qbCnZ7/Q7Zd+HqJd6mrSydeHQ6WA6CCA25UjLFpcTglAAAZx47PW2/Rlxj2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135754;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dB45/ooNh5uj6hsDiO3jpOXwTPq1KuknIcB37XI9s+s=;
	b=d+cn9Ds9IsD+RTjnq0kzl571cWcKNDSs7eIXmZ6trRzObvfHVOL0kToOpX/+pYOk5yXw
	 EXrfbAoGeT54VpG8mrfrLpQSKRrhgsxntqZ6dI5JQggmYrQ0ChNGwFom1Wkvvx2elVB9G
	 5V8oGGhuJlZYc6WqGv6rYp+Bn7IqIl8vUdLHc5r/CcGZc+DpkTclE3LNzqQHSmmeQvgaq
	 /JaAhrKTn3GrEfPU8loomyR3fONcMT5Y+uaLXnc0fd3fToszwnScmtT8euSuEgp/JPVRR
	 Kwf3Zhi/LWO5LonAGLHsQ42Y/nplfIjNkltNb0V/bVrJGP2HUts2UBuaoDXDo3q2E5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135754;
	bh=dB45/ooNh5uj6hsDiO3jpOXwTPq1KuknIcB37XI9s+s=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M3biaMKnupjsYkH6U28S9FfP8GzI8dpH0vVhXPOBwbQPqDS4VT9Z3KIJ45da32CJn
	 3ZuvRP9jPzDIBFR4yjElJh49U75kRtDsSGN9oepJloWVoA5q11ZqoQKCxJHFsWTE/5
	 YKblZmsbyfNdlTenPF/LX0WFRVnWvS3uS06NZIzQIC0DTOBnwuy7+AD4E+T+VEb6s7
	 45AHUFA51B7tOxTZd1o2OdOAbrTIgX/4evzdaS/IV3JNvt2C0lMBqVlKMEzeYq84RG
	 Ve4N8xfSJ5ccVHGoTVxDEZF/uRHsPufifvdKKJrpRfuuCrLFgcb9CQ76EUqA4+/8om
	 lSXARdaVN1DGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 667A9810B5;
	Tue,  1 Dec 2026 14:35:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EFF83373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:35:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E18A640211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:35:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8xkVG1PLwwuD for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:35:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A158A40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QImnQ3Me
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A158A40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:35:51 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so9152330f8f.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135750; x=1796740550; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UX4tIXMr0q+KjUDevvPoL+HQmIsKF1ODgMRRgjfWIMw=;
 b=QImnQ3Me9CxvW14QmFFz4AoZmG+mV966QUA8eWnVabRFc4CQxUPTh/IyOqC/WNB7b2
 kJehJacO9vY3dCjIid/J6qUS0B4M9O/t7AJxITwlyLJEIKJ+Fgq98wIG3VEt3o5QXYXy
 CLZ/LkFNbpiC/vMcX0Pj8LgcdbAJptgsgV1kJ7vbUUgvJDNTI5rTtbDkCMpSLPFf8QXt
 xdwB5acBNQgt6jh4bNJdZfMztrldpt4ptIWb73zBO0bmnOPGG2Bvezc0HD6NJKDoBZIy
 du7omKXwoawnvPLHOOUbRPYRWc2S+lgCiZHtiP/D6a7nfsGDShpq6vwkZUqM3kB514xF
 d4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135750; x=1796740550;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UX4tIXMr0q+KjUDevvPoL+HQmIsKF1ODgMRRgjfWIMw=;
 b=EsLOi25h9QXfVMZ7i6/ppCpl9wjcxdwdrobHh8p2bRWThBb6FO52UzKL1G0uipd71C
 zHGAL6lgh2Qm7c0+eYvxtr3eGOxk67WiUgFJkeUEW/WBMXruBSCRA4VW4bgchpVXksWH
 DtfSPGYxkFFA4Gi2zKuaL4AiLSOS2UZvfya/v+siKc8FapLAu0bpRoaiojxS+4CQrYn8
 i4H3nYOxoeSbM17u6gx/Or9vHPvWWJ3jlN0/I1q7XkFVepUuGtqd9kGeOutDWDXNMLGC
 YUCF/eM24oqlsO6aQtHs6+QnpKKYqZwi/qYaguMby+pdRwu+49kPCRwI1o4+aMMl05be
 zhXg==
X-Gm-Message-State: APuU4Z+OYDVoOJtN36gl5tplKM0ZQ5x04Q4vsFqR4F15e5TzwQRbX/QQ
 QNvLzy1mTgSANL3/xjk8XeZdQUIQQXqYndkDruABRPNGrViwHcd//cwZbrj93w==
X-Gm-Gg: AZFdTZdEXohRmTtyBxiSUeOAmVihIvGfngLQ8gTWKPjiqcAGTL4FUX8xZQ+z7tURQll
 XS1qjNXYSTMYtIacdxKj2ra5iBFFUGAoIt0DvE6tWD01CAj7y8cOKllAINb0PtFCzxA7cV6cuxK
 JPzir0beRZOeSNTVkeSCKguSisH8do26qbRTacOYdWEnV3ffG/8omnTW1YYXsGixpgM40AnBDsS
 tG/i2QKVy5IBQPfG5y779rLQFbBRXtaNWl1Rbysj8WlNQBK4xnrgbzHt15p/H4yuEJRVCmkSuXD
 Zng5dZGbQPnXqCI5koKo0UnEi4Gp2ABKbYO9cuTwVgyvnvwq89H5dcwPGoa4ypthpFgSmXKgB3J
 rO8B4q9e8SPG6yUR2ttFuDe+luOFareQzL9xPx6t/QExzl404q7dZ2Ssv6je1wlDWXmsmWRNqxQ
 83Olh1LEFWMqYcDTD7ixYbz4pXfWEfLe8RutQTvLTCL76gYjYoZ+y9VT3WBlJ8AwKqM2PplWS8b
 EhlGr/T4xkvgyDw0usUF7031zxAYSZmfFdQVeyn1f1NhPCAzKIg58/PV1vpIm7lNXsKAhzKzwDb
 ltSIJTSVnJ6Hp8Ki+KYWEjgQsYQabDMrLFGWPzmYER6UL7ykkj4e
X-Received: by 2002:a05:6000:4617:b0:4a9:760f:1824 with SMTP id
 ffacd0b85a97d-4abb19c153bmr70972058f8f.21.1796135749977; 
 Tue, 01 Dec 2026 06:35:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad6403fdbbsm60080735f8f.15.2026.12.01.06.35.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:35:49 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Baxiche Su <baxiche@gmail.com>
Date: Tue,  1 Dec 2026 15:35:45 +0100
Message-ID: <20261201143545.4006000-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201141345.546588-7-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
 <20261201141345.546588-7-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 6/7] package/qt6: bump version to 6.12.1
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
> For details see [1] and [2].
> [1] https://code.qt.io/cgit/qt/qtreleasenotes.git/about/qt/6.12.0/release-note.md
> [2] https://code.qt.io/cgit/qt/qtreleasenotes.git/about/qt/6.12.1/release-note.md

This is a security bump, and master is frozen, so it only goes in as
one. Please title it "package/qt6: security bump version to 6.12.1" and
list the CVEs. These are the ones fixed after 6.11.3. The 6.12.1 notes
also list some that 6.11.3 already fixed, I left those out.

Fixes the following security issues:

- CVE-2026-9499: Out-of-bounds read in QTextCodec::codecForName()
  (qt5compat)
- CVE-2026-15037: XML injection in QDom serialization (qtbase)
- CVE-2026-78253: Uncontrolled recursion in
  QXmlStreamReader::readElementText() (qtbase)
- CVE-2026-79616: Out-of-bounds read in Context2D.path and PathSvg.path
  parsing (qtdeclarative)
- CVE-2026-79680: Authentication bypass in the password authentication
  of Qt VNC Server (qtvncserver)
- CVE-2026-95611: issue in qtsvg
- CVE-2026-105943: issue in qtbase
- CVE-2026-114369: Resource exhaustion in the WebSocket handshake
  handling of QWebSocket and QWebSocketServer (qtwebsockets)
- CVE-2026-116337: Uncontrolled resource consumption in HTTP response
  handling (qtbase)
- CVE-2026-118968: Denial of service in WAV audio decoding
  (qtmultimedia)
- CVE-2026-120973: issue in qtconnectivity
- CVE-2026-121815: issue in qtdeclarative
- CVE-2026-123706: Out-of-bounds write in the VectorImage component of
  Qt Quick (qtdeclarative)
- CVE-2026-124670: issue in qtbase
- CVE-2026-126606: issue in qtsvg
- CVE-2026-131915: issue in qtbase

> qt6multimedia:
> The vendored dr_libs copies are now Unlicense-licensed; add the license
> file and update the license summary.

master has this already, from 934b4c7e7d ("package/qt6/qt6multimedia:
add missing licenses"). The patch only changes the tarball hash here.

> qt6languageserver:
> The LSP meta-model was updated to 3.17 and is now MIT-licensed; add the
> license file and update the license summary.

LICENSES/MIT.txt has no hash in qt6languageserver.hash. legal-info
prints "ERROR: No hash found for LICENSES/MIT.txt" and copies it
unchecked. Please add:

sha256  8f23b8c34a7f35c447ca415d4505e298b251c923c511d9c04795c8a6a4521628  LICENSES/MIT.txt

> qt6wayland:
> Qt removed the Qt-GPL-exception-1.0 license file; the tests are now
> GPL-3.0-only.

Right, 166 files in tests/ are GPL-3.0-only.

> qt6mqtt, qt6opcua, qt6websockets:
> The Qt-GPL-exception-1.0 license file is no longer present in these
> repositories; drop the stale hash entries.

Already done in master by 9adb79b19f ("package/qt6: drop hashes of
removed license files"). The patch doesn't touch them.

The qt6quick3d hash of src/3rdparty/meshoptimizer/LICENSE.md changes
too (copyright year). That one is missing from the message.

> qt6coap:
> Update the git archive hash to 6.12.1.
> Build-tested with test-pkg on the bootlin glibc toolchains:
> qt6base (aarch64, armv7, x86-64), qt6declarative (armv7),
> qt6multimedia (aarch64), qt6wayland (x86-64, with mesa3d),
> qt6languageserver (aarch64), qt6svg (x86-64). Runtime-tested in
> QEMU: Qt6 core and Qt6 GUI on the offscreen platform.
>
> Also select BR2_HOST_CMAKE_AT_LEAST_3_25, as Qt 6.12 requires CMake >= 3.25
> (this requirement comes from Angelo Compagnucci's series).
>
> Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

This replaces my 6.12.0 bump.

Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261201141345.546588-7-roykollensvendsen@gmail.com/
Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261122202154.3606582-5-angelo.compagnucci@gmail.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
