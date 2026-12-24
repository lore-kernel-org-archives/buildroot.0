Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C0F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tD0n8xLZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12A8740B55;
	Thu, 24 Dec 2026 10:58:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WoqJDeVW_Jzm; Thu, 24 Dec 2026 10:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 649BC40BF1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109907;
	b=bdIiKa3bcY8H0jZmNNTGOKKcwqvgn4gjcZ6DQB3kfUx7/+ttrDS35EAYnwj1GVlkpu1y
	 54te+LlPbiIPGxE2IXK7gB5p9/xC0fg/Mn1FsZPkptl2ZMBgs55Tr0AmlwodKST4P1lRP
	 ITwRFT1QgiA+/0+n36wYSdMaQAmei0sdqkHoX1vHoUxfRGgJP897EqH2WIJhtVc+M3X/l
	 JBzN7i3BjmI0QrQaPDOnyrex6O0s2KTKAKAbiyN0VbnfAhB3x4Cs8NrQFZ25v5dTdZJsP
	 y1xUcycg8G8DzY+EwEHQRgI0lskrv1K/UeDs+9YC+VjakVJ87SEUd4/PUe2y7xD6MDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hluAYk3DBajkHa8Gjfo7s6FPRL8LGw/rCzbhqJr69d8=;
	b=Xh3O7j4oYnUydLMKDzaoYE9z0mvnJtGVgC6yKkbkhoHyCmRIFuSepVw7JVpzrW+GdzEk
	 dDyXl9rhj/rlSLNN/V9y2sV74ckYesZKhv5ii2POrpTK1jPOpD/OGZmfM4EJ4uh5rl/vG
	 Rd04hWQSlF3A4OfD5bbtVp95Bb5nObd5xfccKdQnG82mPRVq3uJuuvgnEEHejR9YF08Dk
	 DEdvh8HN7mcEGW7lWE3sQgAw0pMHfE7E0tA1mebQw6yvnRpvjMS+pMrA8cuz+Xd+MnNpx
	 YHJHn05mkyNgjW6xe3pW1DVc8ipAfWzo3llO/wafzrMl2xLJ4A3t5jjx2/CvMWUyBgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109907;
	bh=hluAYk3DBajkHa8Gjfo7s6FPRL8LGw/rCzbhqJr69d8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=tD0n8xLZBYMbmEnunPUIcR+rXGeg85OWpGKUjX89ygHc/7lnpfSLJzRKwwdpeO0qT
	 IOc3fe6U+fRBRmkRI64/welYFJWSz97XTZpuVAgYLpMR3ns56Lmf/ZS6PYYyUmpeK3
	 YEQTY4DNr0tcbpGKPx8ud595o+8d1Oo5zHqkJhMADf6IqGN6nl616JvAxZp17fTazT
	 /kHPEhpFLpYB5jlrAL/Yqk0IEPssnlu5X50so5+x1PZPNHh0LIYJNsz0MLhxW27lWu
	 ME0SSV6M3hvMRVxGSBuWsIu+r3tyBPTNmHRA1U/Ehz9UMRTZzdkYD+/xGw/J1GoIw0
	 ifCc9e0RigVNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 649BC40BF1;
	Thu, 24 Dec 2026 10:58:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 46DA6330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 38C53405F0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4XzQ03dRMUW for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 51090405E2
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 51090405E2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:22 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so24026985e9.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109901; x=1798714701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ErbXs/Q+EO5V8ZrRZye/G4M4PoyKQ3bCK3ngbDTll6Q=;
 b=Hp7EqE4/S3FWc7YDTfuk94E+H4Lnw6m5g+zT1jnn6yCnXMs8yAUcX4+O7Exs2VGNWs
 wTIpdifoKYsiNrZzuZQhS67W4P0HG70aXEc0rITV0eZWaFUmfpuFzWsswhMr1DquYPGo
 migM+lCTJn/YKiAvWhyHgJGRPdP2SX9XItJ+uSdI/sHWEW0drEnuODWh9CEm6ZeYN2m6
 CVhCU4RBcRjXG3xdmb02tedNBL+ezkqoB7WLFqZb6n5eL3GBgQdjT0XNQ8FdzT6y5fky
 POlXt/qoGz/xi/zZHXipDZulU/+7RMOfjDcS5oJdbSxy+TWckySudiQnSX+DYu4zTkeO
 xZ2w==
X-Gm-Message-State: AB4q+uHA9xj3l/w3JKkG6mc16WzVL3le+4IxAiS5gteyadb4b11LXc1f
 JJea6yRoDiNW7HR6fqcfZiWLCBo9hTQQbup1r7P3TYqzqAlQCGMXHexsUblNg/gZAJFYALg3+N0
 NvtSHQpk=
X-Gm-Gg: AZFdTZdtJrD0xp527WbxlbG0oEaIN6yS1xlRPPrtvo66K7iYMxYAFnpCqXNmh5hBNQL
 0wuOnT2Cff0Uuf15jH1Xn7VpzAJvfK/pKRPfkI6gnsRdEfTcjy5WiUYaOCv7unY5sAeJVFKa0c6
 hU4AglawLwlpTpGO0qk4ZqTFF1IQhK7LLBb467kAzKWVI4Hthu1IWz3sz2JF5QI7RF3PQ+bkGUd
 8W9FyUzLt16QQb2AeF9fjua+wW/WVGeUF+p7KC/RgkxU5tjkGsVSZKE0s+r5OPWwVfK3HUNlGXx
 QHOHmcfv/CPUqjHxa6eIZgngfuBIGh182YPG0Jp+UOk9QBExk2m4JdQDhSwayI23qEr0WHx//Jl
 k+86YSy54kSHWEkg/2hRFjJdIuaE4WFuWPi65I+Ge/WePUNUt9Wd64WBDyM+IE6gdqCqUgoMEXh
 5PerHyoEhM6Kua4ILKbPVfPEWWIiiKCMAyC/vQ7RDCTzApSjMH1lwHLGkromloIHuXahXzJUvN3
 Pcy8RXEb8iHfDyGWhRmo1Eo5dubijarkHnPDssJm/pG8Wudvx2RcG5zRZ8rae83YCJOFBjNPADE
 U+xDTY+2EoOVplRsi0uQV/tfHr4m9tnGfzt07jXkEf02dqQR0FmDQg==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bdcf8b1971mr146444245e9.22.1798109901171; 
 Thu, 24 Dec 2026 02:58:21 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm404959375e9.14.2026.12.24.02.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:20 -0800 (PST)
To: buildroot@buildroot.org,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:18 +0100
Message-ID: <20261224105820.688103-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214122633.2293302-2-chakrabortyshubham66@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/4] package/tcl: use https for download URL
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Switched TCL_SITE from http:// to https://, matching package/tcllib.
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/tcl/tcl.mk | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/package/tcl/tcl.mk b/package/tcl/tcl.mk
> index bb85f57c13..43f9f7f8d4 100644
> --- a/package/tcl/tcl.mk
> +++ b/package/tcl/tcl.mk
> @@ -7,7 +7,7 @@
>  TCL_VERSION_MAJOR = 9.0
>  TCL_VERSION = $(TCL_VERSION_MAJOR).3
>  TCL_SOURCE = tcl$(TCL_VERSION)-src.tar.gz
> -TCL_SITE = http://downloads.sourceforge.net/project/tcl/Tcl/$(TCL_VERSION)
> +TCL_SITE = https://downloads.sourceforge.net/project/tcl/Tcl/$(TCL_VERSION)
>  TCL_LICENSE = TCL
>  TCL_LICENSE_FILES = license.terms
>  TCL_CPE_ID_VENDOR = tcl
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
