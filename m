Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEA9606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 16:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Yrv7ubEo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F978810D9;
	Sat,  5 Dec 2026 16:12:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eIpAs-OF1Oa5; Sat,  5 Dec 2026 16:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABB8C810EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796487171;
	b=nvjZV3MEPWakCycDoH29AGrcDIj7/bIiWAaM6jkHle0HDDzDYlz43VuUFG80sihBsGWp
	 nl6JgIfQ1F/ds2x+fGaQTrX825sfEWu2/AY+fHH+3wMwaYdJ7Y1DW/HPVhEK09i+gpaae
	 hqWUE/FI6dSA8aRFVXrPmwkgXLak85LGEN8Kmp3PBaUQ+ALOI11nAdF4DUoTFXg0L31FI
	 TnNyZMPGU3VaeXoxlh6hvWrRT88ziuo0RFuVRqHqkvcsgEdBaXgLSzcbcMFhWRzjzRn7y
	 ivSXpmmD2d89KF1AynXbnLDeprjofiRMgQe9DqYM043C+aIQl5DJJF8my9BBkFmod9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796487171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=eWcmAJGOyjHuXoilJTTUTHQb2a2rPL467LzqyggeDmc=;
	b=pRsqFK/UXI/4PNe1nMhUtjJc9PZd6AekQCk7RMqbhwWROJ5a50pbFvNNpQOeYHqfDmGp
	 qmfqKPw6xx6B3EWgpM+JBpmdHMx9SuNzamd5UbalIOIKl1R8+M6FURewvJMSOVqh1fPkw
	 ugzllih4NmWChhjc1o+ZP28zyJU9XlTp3VmTuF4S277/U+33U85bSQVuatIRnV1ivEqh0
	 TM5YOnQwZTKI+/S3VNP0/iTUoBv4IsBtJXvAeos61yJSJ0phs3upcwWYcsKYzlPK9KWry
	 tYr3h+YhwqqvrHdca4tuYpXUahq/FlkY2OcpW//8fe9QYRpLbVd9VWbMB4vXEiu6O9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796487171;
	bh=eWcmAJGOyjHuXoilJTTUTHQb2a2rPL467LzqyggeDmc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Yrv7ubEoboE+pfkf6XlAeDgLCWQUbNLohQWU41KMhCKyxb4lWTJTyb6i/fAZsR8dC
	 5GKuQHw48l8IzITMk5G2sqzMD68RvBerB6LGRT9nnX+4WKJ90otVKLrleK1U3xkksp
	 fnGgwpR5+vJKB+ItyFpLCWOu7D5TCcyPUyca7vJCYOFBLXerO2vh2ygRMJee6D6FUN
	 z2Y8ppdq/ZJFmwCF9ovWzCq+FIyzomxI2kGANZtn5PDAlQFyjVsCB+PAMTFHxahKoE
	 QEsKClntwrQ4YS9bD1j0XNkX4+2822RJmqoutehxRyjw9wSx5mHYbY+EwpMxKCkzbK
	 j245YNC299wyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABB8C810EE;
	Sat,  5 Dec 2026 16:12:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A903C325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:12:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6D1B40A32
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:12:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id anDIAM3AHp_I for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 16:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D41C640A0D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D41C640A0D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:12:49 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 1A5B55FFC0;
 Sat,  5 Dec 2026 17:12:40 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 17:12:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:12:40 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>, Roy
 Kollen Svendsen <roykollensvendsen@gmail.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Baxiche Su <baxiche@gmail.com>
In-Reply-To: <20261122202154.3606582-3-angelo.compagnucci@gmail.com>
References: <20261122202154.3606582-1-angelo.compagnucci@gmail.com>
 <20261122202154.3606582-3-angelo.compagnucci@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <29cbd1187772e1f828eea8853ae7974f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 2/4] package/qt6/qt6declarative: add an
 option for the qml tool
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/11/2026 21:21, Angelo Compagnucci wrote:
> qt6declarative always builds the qml tool, which runs QML files from
> the command line, and installs it as /usr/bin/qml. Most images run
> their own Qt application and don't need it.
> 
> Add the BR2_PACKAGE_QT6DECLARATIVE_QML_TOOL option. When it is 
> disabled,
> the default, remove the tool from the target. This changes the current
> behaviour: enable the option to keep /usr/bin/qml.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
