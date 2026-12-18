Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57370606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 10:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hOg/XHek;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=X8YfbY8G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2899E40F58;
	Fri, 18 Dec 2026 10:27:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sHzUpW3foV5V; Fri, 18 Dec 2026 10:27:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56EAA40E0B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589664;
	b=tAOd5Tv7zSK+6RirCClNiQS95vG8ui1V8b6Ems454/EzAW3Z1U55jiy7TCDUUWm0BOQk
	 U2mQmYEVGn4OcYVC8vVtEJXIqicTCFEI5U7GusjW8sf9aF8uf2coIxskYcGPtW65uJAL+
	 6Nn4I5mUezrFKcyva9qBaytZIMsndXk7SF7SGfZQ5hSgRokhUwAUIT16Ztj2CnjsEhZJP
	 r7YwKDsXQL/f/5/aydqYdORu3ZN022QPur94xAaMAG+g9a7zRvMFtZnIGd2oYrwXqIxKf
	 +1x6Ef6uQt3kfNv9Xm4LD5AQ+LlNqt2AeGcprZNrtXOLZl69Y/ASY4TnNrDargBsTYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JtRbW0ZBERauPS7IryWV0++uy8Y7GYDxqEEv0JYJdLQ=;
	b=krM/vfXt4qR4c+saQP0Zh7K2aoKLqc8P6sSKNmwxXVBiuBuCV5pYWD8G13yRv7A2sul1
	 n6RFCW0neH8925CWG8xV3lZxqz59ulSs5qMdbmRp4Yj7hX/QTKvYhedgBV6vm60CB6ocC
	 cMvzYw/L8C06/g+rGyUvecVBADX3OHk6OH7cwysXL09ZTvMWzexAqbgd7WG/dcI3c6QsO
	 P3ryBPxySyMexzqWAD8Cd3qWG5tgBCU2ETcK5nIBU1IcCh1HdhzK2A8hIP4l0yzZEXfxs
	 8JJsOFjxLp7PIcTFpDizes4wLg9S7FzXy2wf01FTQJvZzHHiwBQxlc0exPZu75X+A6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797589664;
	bh=JtRbW0ZBERauPS7IryWV0++uy8Y7GYDxqEEv0JYJdLQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hOg/XHekmDE4DOTaqb94Qsu70SILcLMR64E5xS1Rw2SV/uv1trOdNGQwdNFFQhbBU
	 YQFq0eX+Z4RQrdrPziSnpQmOteLriz/e+IDL51GPlEVmsRyjlPymV5FGrRmDivv6D3
	 lM8rfqTcS9QuJNaRLGW+iDC6XF/ZTt7h7QzuCf/zu4mvsuq9SZgOQEiza9sqz9SDGe
	 fcF7KEzTVrsroQVad79XICb19lcA/SRNf8lQccucxgNX6ACVlHXkYLodSuLWlLd8X8
	 +Kcu6aWXHYVP6wc1jFxVJhylXvjA46Rj1s7sMDPUb4IwxGxlzU+0A+qMmv/9udQOPt
	 tDkJJM2QHo1JQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56EAA40E0B;
	Fri, 18 Dec 2026 10:27:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D6ACD7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:27:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 36B6A608B9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:27:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U63OsQjxi81u for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 10:27:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58EE56071C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=X8YfbY8G
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58EE56071C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:27:40 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=X8YfbY8GW6EkS3ZspoVZVF5aFEPWcKMMAdinroBH6ORbZXocvw12E/h+K5z6UIiGyDcTUnDUQdn7kX85pF9yfTXWjBUFNYGGg6SC4i1AMd3S0L6uK/x0Lkway5huLDaRYbx+WDqkcAGW2aIEZtAdXnLDe3pz/EMno3OSjSAvenkCtFLmfmvccbHej1XpcP+2PC5LFgxc17svXMUjADLwsipTul9YzaPaqopFYNIFOCZFZnXyYh4VwA6aGn370pAeKLo2X7pYe1W2s2CyufE7mPO4WWbqRigMMEggTL8ndGvUEuBFeAcYnKA0YrV/rKxts5UB/G6DkSXW5zGG5kdz8A==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=8UibAGU9gAW9Epc3dJqY/Fcm2pUwVM7qgkGIoP/D1+8=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 911171100; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 10:27:34 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xeVBV-00000009xmq-1iKO;
 Fri, 18 Dec 2026 11:27:33 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261216170427.105229-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Wed, 16 Dec 2026 18:04:26 +0100")
References: <20261216170427.105229-1-bernd@kuhls.net>
Date: Fri, 18 Dec 2026 11:27:33 +0100
Message-ID: <871p7ehoiy.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] package/kodi-pvr-vuplus: bump version
 to 22.3.8-Piers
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/kodi-pvr/pvr.vuplus/releases/tag/22.3.8-Piers
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
