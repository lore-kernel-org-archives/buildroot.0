Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7388606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l2fJh1Iy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18B5840A22;
	Fri,  1 Jan 2027 11:35:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DWMBU5updnVS; Fri,  1 Jan 2027 11:35:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9CF07407B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798803339;
	b=MlztKgG2DLzYI3w8mkSLFJiNC969SSXMVBkw4pBSjVY0XGlD9QyiBQZdCsxoy73nw0A0
	 UPhrqsfxl+Fkaf5KM6jYDRnOq8QMXdyzGNaHqJarCtgxskLCuzzqPmgPLPDyvrcEUin3C
	 TExADCtubLsq1d1HuKNA7Gw2uuRnaYRavzBeK+pL7gUJbjoeu1cocAapjbjbWJrM1iTnK
	 hnlncg2XlH/AvalkK8tj2JfDQQrnQIDh79HlUkhewqMokHRkJVmsUrDKnAPOpphNvLm+9
	 T5bFPZ2J9sqMGXvTaXSI+nwvVG+GG9C2fTfhQt04dRwZBoFKo5jd5ithubmYk5guH6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798803339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=WhIjiX5JcvECxdoeQOLaGFOvg8zW0gYLz85IYrieypE=;
	b=CsdQhXfxinadjH2/fEu3Hga+O2jwB1eNMX8DysN7DyYxtvQhXSZuc1Afo1y23JG+LpiW
	 /LBrWY6lUGa+ubsiKr7zrCBZWz25Q/kt8DNwms+Xc8L2iyj65JZIAuBfoBsAwGoAQltSQ
	 /Tc/ZYla1enyBj24aQBPs8lcFpPCUTDaO1DuG7AuCfKHJT+Noifq4SuAqT1EUulPyocXl
	 aTOEsMyTSn26a7xd46AdXZMB8a2/6d3gF81oAq2+28bWJkhO0e8b9QfVevQjnuhZrwLnw
	 o2cfw0HZ/h8UDCIk8a5mlXSZU37DsH1JxPvgmtUlAO4XOYvtsq5QWoJ5fiTJiK9+7vQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798803339;
	bh=WhIjiX5JcvECxdoeQOLaGFOvg8zW0gYLz85IYrieypE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=l2fJh1Iyhpw59z3d2xC3PMvulqIYAP4au6tVwsM0gass30lrU5O4tYHT7b9va4XCN
	 D+HDctmhbyDfRc3fx2ldvp1OnS4g3376X1UQ95M3Ko1Mui3dJNEgOeYPfl3TnGYlu/
	 qbQ5JRhm1L+/nSjF1fisvpNuBS2vOLbz7qbKuWn24XXp7wcjSGZ1wERnvwXuzDIiW8
	 pfA5n55s++8IY7hSCCBHx6eeFq2tWh3oqqeAR4FDV/hrgTRJUpBOY9LfJt9yrCMB+2
	 d4N2ulD2ZYsB0sSx3dy9NkuElPdFj4VAOpDyRwhSlnSc2eUfeZumIomt9vZIDYXnme
	 Dy3H+RhA/jQPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CF07407B3;
	Fri,  1 Jan 2027 11:35:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 12684D2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:35:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 03E9980BB8
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:35:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rmAcf4oLjbkA for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:35:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B8A0F80A7A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B8A0F80A7A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:35:36 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 6C58213F879;
 Fri,  1 Jan 2027 12:35:32 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 12:35:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:35:32 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>
In-Reply-To: <20270101102856.3083123-1-bernd@kuhls.net>
References: <20270101102856.3083123-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <508976244be3d6e2b8645f1b9f1c2ecf@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/{rust,
 rust-bin}: bump version to 1.101.0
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

On 01/01/2027 11:28, Bernd Kuhls wrote:
> https://blog.rust-lang.org/2026/12/24/Rust-1.101.0/
> 
> Removed patch which is included in this release.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
