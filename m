Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5C1606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 12:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lq1zr9G/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A660E405C0;
	Tue,  8 Dec 2026 12:15:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BxeI1oNlfK-l; Tue,  8 Dec 2026 12:15:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D427840587
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796732136;
	b=pkvWUIowZRdTU8Gt6ex0QYC7HnGvx8UEljThPeeeoV/8s2ZuhF7biXClEfEOX8tpI42m
	 PvxYBxW6g7DmYvqsswJmQLFEJMRBQEpX8vZp5NNHez0kM3E9Fju7T+Zcg/a2126MMYiv7
	 xISrIC0sVxrhJcCFG6CoNQvjEjgOStuCCpFtFXPf96yf0lyF3fLOG3bC1po1YhJX8wcFQ
	 yM1l1nZ+hsiln0nrGMY43PYAxhtt2+FQ6cpbeJaxMOmDdOtHKwZWBfCuVyt5s2Rl+HBs5
	 aQO0seLiHwIuSLr/1nQNH7JBgZlrIITLaFYH6gRTuK6HoIjp+u+EQpfBLpTTZnmp0QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796732136;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=7MAY0p5cgUyRAlOEJWzoJ+wVJajPgDwK8Xsl36YWAb4=;
	b=JNyqdGCXO+SHktuaJW07gqW9mE4WSuQKNw7asB7Wxrii3A2qd4MYKD4CfMXtvqye+NWC
	 1xRumwm6GSdUFagGo8N6HzPmRmXIPRz0WDL+Osr0XmQONmmLmmnSJo30/l0M1zdyNrKy4
	 C69d6t+vHK28lt2p2TMMjB9SBmxdFdBJSEoRq3of6GFYtu0o8HX2eC7k0KkJsPUTQ99rt
	 n5yFND8f8YK6yUHs6XREztUz/cDf/VjwmaThcdpEKfiVI5ICNr7jFDyqiidK46mEG88Jj
	 3fKRPdOoNB9q991blAcAqxyrau/fbRVaL43kQ7pfiWRe5pLCA2/qG09RmUqEpILTgcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796732135;
	bh=7MAY0p5cgUyRAlOEJWzoJ+wVJajPgDwK8Xsl36YWAb4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Lq1zr9G/iP+ZlYYZsTdwDUKP7uDyfJ8OSFv0YTaIvOjvnfN8Srpp4LkFxhezM38wY
	 O8mAZoLjxxwjur7zFZKdG86pFeSEqZt8QFeOFexMaGzE1wa9s8WGlFdT5Rwc16xqam
	 OHjwHdqz7pNAIhtVAS4sweIsbD5k3doANiKq59AVpioraNkO5VhkuuguaEMPkZUhD7
	 GA84QAEi93LzYIt3WTQubEy6hrdfHKcJ+A/ht7AytnO2wHb9ywMjKd3TFCaSZ5syEn
	 Bd0ix7zAz94NecfSE5vbqHSzRN829ip08MzrQJWqRjgSky7sD6nmpiZGy7tEv+cQcb
	 QOtGD37T1He/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D427840587;
	Tue,  8 Dec 2026 12:15:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C55591C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:15:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB033400E5
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TGLFpJ6BGU0d for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 12:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6292F400AD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6292F400AD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:15:32 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 7B0272C81B7D;
 Tue, 08 Dec 2026 13:15:30 +0100 (CET)
Message-ID: <c6f29d92-3d8b-4f64-af14-768df2868e0b@bubu1.eu>
Date: Tue, 8 Dec 2026 13:15:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com
References: <20261029095459.4163256-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
In-Reply-To: <20261029095459.4163256-1-dario.binacchi@amarulasolutions.com>
Subject: Re: [Buildroot] [PATCH v2] package/drogon: fix build with LibreSSL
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/29/26 10:54, Dario Binacchi wrote:
> The trantor library bundled in drogon 1.9.14 fails to build against
> LibreSSL, because it uses SSL_CTX_set_cert_cb(), which LibreSSL does
> not provide.
> 
> Backport the upstream commit, which disables that call when building
> against LibreSSL. The patch description explains the details.
> 
> Fixes:
>   -https://autobuild.buildroot.org/results/ 
> f1c7a336f3fabb2d2a2793930573b69bc47c3ee7
>   -https://autobuild.buildroot.org/ 
> results/795c9ab125a029f0d90a267147cb6d6d80887688
> 
> Signed-off-by: Dario Binacchi<dario.binacchi@amarulasolutions.com>
> ---

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
