Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A1B606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YbxmdN3j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Nm5K2Mmj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0B4960B3B;
	Wed, 23 Dec 2026 14:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h9tZ342VqkIV; Wed, 23 Dec 2026 14:10:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1761660B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035011;
	b=KP65Olg9N9CTz4toBzXmkshzLjyX31lD3JTQoU+wZdHoJxdy4ydklUmMCjaCmUSmeohR
	 QHCuRfbgDjNBSJno8Qagk6WsX35VnGbOyNrWLkvvzFEW5yLIyZbS8IgZau7HHrWrC2C0s
	 bNfXhT0E6/fGYREKpwmJSx1DJv/69YicBGbZgYhZjmkTvvfcaD46pW8BVvVPRNXShFWWz
	 zAJ/qCNfPtNlIbm5cANRcGT3y9iVRXijvCZblbshE/szuxPH3DTN0ekhJTP5LyjIn2xVc
	 ssR4/cv65RTx8E1Cw6QOOkBZC3mbef07LvEh0YQTe7qePrR+bXeO+5jkPW6seefJdig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GthEzJLszlAhBK3ocel4uZUa1E+YZ+mk+fwF7nxcFek=;
	b=NpIUprEeBCnCoSM4VoJlCLFEOMO3jvb5A5IZEE/XA73LjD3CnkhyNHv/nK5xYiH4vm12
	 1IOpLy373u6DSf676MTvFtFISMm6Kx8XwqTPPj+DUCes2eJJRJM6ICqes1tPxu6yxH5VC
	 Tn3QUDxc9PTdMYrAAHf/yCPZCeQjoyUj6e+rh4iJIWH56Yo99Z4U43vvOnPxVg5x6asOb
	 gbMk5jfdUhhvN2sXdzxyrybqB9x7RiMTuvQIbZxS7o+c57MeesLH463BKsPVbYQWTJZKh
	 qBU45ZxukTGohxib1qAzM67TanhxYOPLudqZLPGDpDVoCsiFNH1qqCGQ0e0JavVqXiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035011;
	bh=GthEzJLszlAhBK3ocel4uZUa1E+YZ+mk+fwF7nxcFek=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YbxmdN3jzeegzYdPLvK+iaFpGp2BVtFtmM51YNOscdF38tTvUH+z0bqywcnyy1o2a
	 bq3kJRH/h7gGsP+yInG6KWPniaXxonbTNJdAekvdlQkhF7tRUZiL3c/D7iIfOS9PwJ
	 G/wlCp2m9yN7NkFnBml0mgnBtYhoEFvEp97belC1aS4IC5oE1aA3kj8ZgI/SSVOmRK
	 qFNHS+8JyjDGhBL3OnDa7c8Llk7EiSyngy4wVoZowu036CFolNRWHMB428S4h447PC
	 H8WJYjwM3EUL0XQ822o9r2EqabVWQPvgrUBY5oNXcq5P/ftUanTRmBz9Sg5iHrGbJF
	 RyH6ZLXsvDoCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1761660B20;
	Wed, 23 Dec 2026 14:10:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E152835E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D03A380F90
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PfQDUJD1Tri5 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E8C3B80F77
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Nm5K2Mmj
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E8C3B80F77
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2ZxWjeHV5J9gN2ZxGk6P; Wed, 23 Dec 2026 15:10:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035004; bh=MhY0jKxqjj/c7q3KYxQeSgUYnpIfJbyCcKWkE9mSsyc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Nm5K2MmjR+451r2n/O7PDkZ+USSIaTgtrJkkNI6tya8ryHjy5lbcwM3AyakOhbb5r
 S34VvVAerj7cB1mBteepLUJFVofKaL2Z6NB9Ys8OTPuqwlHLiPxYlsDzDmoy4d4X01
 T0b/Fv6ElKTQc63/Qtjk0Nmx6kCjrYPyGaUiXnPvboXhzIN9EoDPOWvyrD3uSyZc1O
 7OKJkXcu9p2V+r4yGt4xiuIHjGs8WYx8F1lC8Bmac6tgjjcTxN1/kmveMbSMHbKxhi
 1dB5QGBabz09/aaKTGnXAFzHWXB6QTgXwnN9xLhlyPKZUBbqpYoAmjQ3p+2mVb9G9J
 idHCiNHe0GWUw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alex =?utf-8?q?Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: buildroot@buildroot.org, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, Daniel Lang <dalang@gmx.at>,
 Valentin Korenblit <valentinkorenblit@gmail.com>
Date: Wed, 23 Dec 2026 15:10:03 +0100
Message-ID: <20261223141003.3535841-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260813191715.3421187-1-alex.bennee@linaro.org>
References: <20260813191715.3421187-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPzJDLEfcCDaDcDSkYfAGA4P23NcjdaNkdxdY6nlHayXR/LLcFbQnrDNSMAIF+8q2x50zlB/xGToPAByXyN2jniPuWqj89MYv4ZFkCPvVPGILD8lmORE
 lFJbA5WtAvWb7iHhosSRNeMODQoEMD1tvdT7jtE5QZRNvWHf/y+jA1URH42nPplliolX36DB1PA6VzbvKIPpzKdmbSOEP54d+bfAyAbVEB4GEcop0t1i3NhE
 NkJsspsuPvDDRHT9v/eP7LXeT6RQhZwcpx9uIrPlGAzf+CWB5PHAOo2xc727LhWmLg6yrAxmLsThduaUgwwhEvUFyNSRnwNVn6+SQQO18GDYSrCzT+2/+GVn
 2uzYpi/m2jIXnx2/Y6BFNb9Roi2VuW180cYg8fH/GCbu4XXqZz0=
Subject: Re: [Buildroot] [RFC PATCH] package/clang: force release
 CFLAGS/CXX_FLAGS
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

> +CLANG_CONF_OPTS += -DCMAKE_C_FLAGS="-O2 -g0" -DCMAKE_CXX_FLAGS="-O2 -g0"

support/misc/toolchainfile.cmake.in only sets CMAKE_C_FLAGS if it is
undefined. Defining it here drops all the Buildroot target flags,
including architecture and large-file flags. The same applies to C++.

Could you show the configuration that produced -Og -g2 and the actual
compile command? If an override is needed, please preserve TARGET_CFLAGS
and TARGET_CXXFLAGS and adjust only the relevant optimization and debug
options.

> +HOST_CLANG_CONF_OPTS += -DCMAKE_C_FLAGS="-O2 -g0" -DCMAKE_CXX_FLAGS="-O2 -g0"

Did you also see the slowdown in host-clang? The target toolchain file
does not explain changing the host flags.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
