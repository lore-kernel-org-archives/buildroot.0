Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F417D606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 23:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FS/HdH1y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C52B340D5C;
	Thu, 17 Dec 2026 23:59:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sqrnRNwmi1nh; Thu, 17 Dec 2026 23:59:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 00C2140D5E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797551983;
	b=Yz7jaIaW7ZvbhT1jPfo3fOpbVpI8MFI6q20nQ8eQZqNqfRmo4ykc11zVX5wN4v5gpTS9
	 EPelm19Bw3wC/RJshOotXBxVgp7Xnc8wWkn+iRhxWyWfkaozfTo8PWsTBkyrR89Pu22G5
	 N8xiC3AbY9+kgZk8bLeDxEq7wEiZNHr8c5qryHQmnr6e65QgvyDklwy+THezuInCro9iG
	 etewWvurLCZnQZwodbWhdPOLsDWirffR1Rftnp6tX6vwvArIDVCoxz29eKozuUrRKRxSg
	 jVM8jWLVubD4Sxxa4tsGmWbetyrcDGJlb6Eo/ri+sCX0T4/rtpfzxZedkfqpwohEppw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797551983;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Tix5pYdpHrMJ94qUs1g76j3nuraCV28jX7/j332R/hI=;
	b=NjIfysr/3YYDf0iQpIcu8mKnWsrbEsG81hZb6ZnAPbJdNWzIOT/Rt9da9+9NaptOVdzb
	 5phGhQPLTvpO6S32aFd8JIl9PCBzMh2ROtavC4gATgo5iNV1xTCZz4a41WjrslKpEXHkU
	 RnFOnLyZiIkTgrzVcnAIpXpjB7/EuWATWqoqGXHlx0r0z1bB0XV/BnshquSD8KgE0zyGz
	 A+BxKWL/1WwEcTKn7tIeEHS4p3EM052b0/qIH14Nf6BZ7AzoDTZcm2kD3VtO/rWjsqs27
	 cj+f6c4BYw5jEeqntUHiBP34Oy0MkwLU0EgGO4fEY+nwMJxkYM7DjHKwoq5PkCBuR7w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797551983;
	bh=Tix5pYdpHrMJ94qUs1g76j3nuraCV28jX7/j332R/hI=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=FS/HdH1yYwWtC6i3JBthOAseI2FtyFYuYy0CG+JLGIZClUJ102zshiA7uF/Q+/r2/
	 HVl+pkKWSrJieWqBvvMGYcFIr/4uMoIPbnFmfatpwd/oL6GUGegzkoXPYEyem72WlO
	 rc5c3KnoBvNGC3SnWYG59OiFoGSbxM/g7PogabbLDX+jE2GUraX4Q2VzBiwzhZTo5J
	 2M1lWnpJ5P+oxObXmtItYvhBmLQ1KuAMdk5mmokNEKxgwlZOeDSo3QsyMJVsk+3Uzz
	 LXuL5LNtMEkq40ClTwrNW8PBtMAljSTdYXCPX/yUJXlBQSdxrkCSAQELHd0q0sQI6h
	 GVo1lsPgmvtZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00C2140D5E;
	Thu, 17 Dec 2026 23:59:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C21F02A8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:59:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B3D5360B8C
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b5Qq1UfYH46N for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 23:59:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBF0B60B7C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DBF0B60B7C
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:59:40 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 5BF2D2C85782;
 Fri, 18 Dec 2026 00:59:38 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 18 Dec 2026 00:59:29 +0100
Message-ID: <20261217235930.1275122-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217141146.3481299-1-giulio.benetti@benettiengineering.com>
References: <20261217141146.3481299-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/vim: bump to version 9.2.1536
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 15:11, Giulio Benetti wrote:
> No security advisories were published between 9.2.1509 and 9.2.1536:
> https://github.com/vim/vim/security/advisories
>
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
