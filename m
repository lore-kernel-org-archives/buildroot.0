Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141F8606A325
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fA7b39kF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D620B6079A;
	Tue,  1 Dec 2026 13:36:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X96XH-DZjCAt; Tue,  1 Dec 2026 13:36:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 887EA60730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796132181;
	b=fs8OxR+AKABny24TamnqjsSe4cmD96E9Cln3cHg23kNxouyYIsLsvYLNUpfFz6PzD6R5
	 REgjWBK0UaEXh0YejKeQ5+ly2vYzyEK28TIktZiv8e5ugx+Ft8+8V18aYo4ImKn45sybs
	 eL7Mgt9rn4tLgj2ZwlZp/tshqyu347JLJnCrgO7NBpetPTlYu0URCz6vzWKuUMwSdBacS
	 a2XhceO5gytsfmvh6bMa8tQDaouPY3OEytv0/gy/WTNAiXd6bQuq5adp7sSmgjSgpa9rY
	 WE+JUNLtIKHD6VgGMyBQ5dBYFx/7t8CbjSnrbXqOhmwHPMBMWgemuzIqHs28v375L2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796132181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oUkO9oZcInWwqQKNJEtJQoL3QS1pfcnSwrUzy1N4Ydc=;
	b=ck32ff3HUpz7qJ+Gv6bVcWFSJ9E0jEQLWA8SYKH/S8REjknNdH5jI8SFk9K8IqVhOTrU
	 UJEosrAJ1kHCguU/0gCq/yxIYNHIyN5k7EksBQQ08+j5UfsF4L99vaRvyIi1hrRr3v3ql
	 55PLnaKTMGuh25A13aal60tpqHPxfyxZReVSAgAfuJAQy9rWwwlBiQokaepHsNgiINabz
	 CvoJLPCVB1mqjC7q8JllQ8UR1CZGqn9F9Pc9FtalOOePaKXw+SzRGtY46xoXA7PNBSXb1
	 4tWwOONZYHxCdTYADuRUb6RXiSt1Dq7xaoPQyMKbctWkwu7lSbCQHMbWWBHqZVI9dJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796132181;
	bh=oUkO9oZcInWwqQKNJEtJQoL3QS1pfcnSwrUzy1N4Ydc=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=fA7b39kFIwgc6xAECVhR2OZw4fY0aT6pTz7b8vf8e3ekXbirKavXBQ/iWBRrE9ali
	 ZKBGl6TKVRhXKDGGoi8LwQ2TQ98qf2I+dArr3ToOGrG/n0bbIShhnA4aDOkW7DIKid
	 NZ89sD1ZOxKt1S+sA7HPoBIzMLWba9MyKF7KmO6lXXRMopGMzJV8HJ3IxNFU67vk6b
	 KOkeZvgaxefczI5Y7v0Z9MBdmU3V9aJPZw3bKCOt3UDRmCq80e/D8DCLVjPkn1CxZC
	 UK9sTsq3lAvpw5tff/JgfQfAX+T5e2AgA5ssCZg3tGQAgpXyvdpNtCBfGdcW/inVk4
	 5DoMOVdDld2gQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 887EA60730;
	Tue,  1 Dec 2026 13:36:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F941373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:36:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9CBBB80F6A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:36:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZME7aEv9mS5D for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:36:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 226F280F68
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 226F280F68
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:36:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9644E1A188F;
 Tue,  1 Dec 2026 13:36:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 682D6603CB;
 Tue,  1 Dec 2026 13:36:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4CCCD11EA156C; Tue, 01 Dec 2026 14:36:05 +0100 (CET)
Date: Tue, 1 Dec 2026 14:36:04 +0100
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Message-ID: <aw7NBvjy6-bbk8b0@windsurf>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
 <20261201130725.346386-2-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201130725.346386-2-roykollensvendsen@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/8] package/qt6/qt6positioning: select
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
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:07:11PM +0100, Roy Kollen Svendsen wrote:
> From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> 
> The QML module of qt6positioning is built when qt6declarative has the
> Quick module. Its PositionSource type uses QTcpSocket, for NMEA data
> over TCP. It doesn't link to QtNetwork itself: it gets it through
> QtQml and QtQuick, only when qt6base has network support.
> 
> Without BR2_PACKAGE_QT6BASE_NETWORK, the build fails:
> 
>   qdeclarativepositionsource_p.h:22:10: fatal error: QtNetwork/QAbstractSocket: No such file or directory
> 
> Select BR2_PACKAGE_QT6BASE_NETWORK when the QML module is built.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

As this is a fix, could you add a Fixes: tag that points to the commit
introducing the issue/regression. This way, the LTS branch maintainers
will more easily be able to figure out whether this fix needs to be
backported, and to which stable branches.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
