Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF3E606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 16:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G849jEqA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0168D810D9;
	Sat,  5 Dec 2026 16:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLhxZe44l2Yg; Sat,  5 Dec 2026 16:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41C83810E9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796487049;
	b=sRhF5qESkM899Fv+7W2kVbLnfSYRrd7F8jRhFH3Wwjm5b3qdtA6pEhmg+wdaFmKmUUvc
	 Dm5ceQIu/bi2okcFtnmzeSxO1u10CVgOVZfMwmUGB8TzdQ7s3+sDgpDjiIVx3JalkGAw9
	 NxNlrBdkYB0NZQbth5fQeTclf5RXZliHqPg1KcwJRAuK2CW4KvJ/sseOMskWn15cRXAjO
	 O6A97sQZ4MhH7U8IWAn2JjgHV5kWfghZ8SvlX98wJe+QiX8itVyaLJnNhy9Y3v7xI+rC7
	 PJFRrxCC+VtlrhSrYzKA93RpO9bOnwRrBppltcOut9sOrCE/MI79qEFkDMwf0xgKTxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796487049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=kfUa2o0XFjhMsBdj7zZUDEM/BqomO4PxSVs8fJybgNk=;
	b=rbrS+sTSKfBu1+P00cizFDDljD7HVDuUk+6841V12j6944mNDuPw+l8hjR9dGdUSQgEL
	 Y28mbnMkD0CODkAYpEkuhSvCV+7J059IpPfIL08tf3UTXTaAmm4w7OM7s1tWfxHViDDqt
	 K2sCEC7s5QrcwTZrBiWLLGFQEALNoHV8LAfhCsC8DdFqKCRVjuOWzvd+ww19Qfx7j70DE
	 rVV/or656UxAPxzmGz6G8nTxvPNMVfmP9TP2l3BdEnqGt+0yfUKd0rS+9usO4VIi8d74M
	 9Nf62WAUSqWQKMmPd6pox5wVCVIHVVtvnEIcqA6MYqFJ+TfYDqakZduHRiXtKcJmMsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796487049;
	bh=kfUa2o0XFjhMsBdj7zZUDEM/BqomO4PxSVs8fJybgNk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G849jEqAJBAoGWfHD4cBW5RmItHdLCTCrARFy54SSm6ctDAEkj1gzgfWU8SXYqEGI
	 M0c6aOJ03OTAaoFGM0y3fkYcJDOS3DDvdWj8/9FBrWbFPFo74AfrBIWW+kpwQKv8I+
	 YPLkDFnKbAYpRq+ZjNCEFjTSUrwNsxJo/oIRNmiQS/j7gXu3PHvfTnrf0qyVswDlR+
	 2V+33yYyf3CnjGe9Lc/E+ua9aWHjVZwu/km5OLSC3JkEM+qvx5ISWq6dgnN6C/fBaR
	 FbLhfkElhPp3E8y3rbNZndH70GE8QihkaYq4BZhji/+eY52VoAeXhrCOr5T6omkXfn
	 RLsm00OfTiNbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41C83810E9;
	Sat,  5 Dec 2026 16:10:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BFB2158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:10:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6149D810E9
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:10:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RNcyCJAIdpAv for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 16:10:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EAAAC810D9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EAAAC810D9
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:10:44 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id AE16819F576;
 Sat,  5 Dec 2026 17:10:35 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 17:10:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:10:35 +0100
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Cc: buildroot@buildroot.org, Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Baxiche Su <baxiche@gmail.com>
In-Reply-To: <20261201145058.610486-2-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
 <20261201145058.610486-2-roykollensvendsen@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <9457e30aadcb0822f99ca21cde16a115@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v5 1/6] package/qt6/qt6positioning: select
 network for QML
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 15:50, Roy Kollen Svendsen wrote:
> From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> 
> The QML module of qt6positioning is built when qt6declarative has the
> Quick module. Its PositionSource type uses QTcpSocket, for NMEA data
> over TCP. It doesn't link to QtNetwork itself: it gets it through
> QtQml and QtQuick, only when qt6base has network support.
> 
> Without BR2_PACKAGE_QT6BASE_NETWORK, the build fails:
> 
>   qdeclarativepositionsource_p.h:22:10: fatal error: 
> QtNetwork/QAbstractSocket: No such file or directory
> 
> Select BR2_PACKAGE_QT6BASE_NETWORK when the QML module is built.
> 
> Fixes: cc3a1bde77a496b5f205e0bc00035c2508c7a931 
> ("package/qt6/qt6positioning: new package")
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
