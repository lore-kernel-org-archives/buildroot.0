Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1370F606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 20:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L+jF9Jku
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB43A80FF3;
	Sun,  6 Dec 2026 20:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fJyaOeJlfspI; Sun,  6 Dec 2026 20:20:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1AE180FDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796588455;
	b=kC1Ocu2WKVboAWJkAKPGqLAi4uTs7xnqKWNKGpmxU4tT3VLylJEh/UXTmQAVgVwM0WGn
	 dPhSyTuPw2SGbGSafjQ2Fu/JG0byl871D/G6rJK0T5LSxZegXcrcuxcsnDp2wzHAy9H4/
	 fjIA9YhfYO6VNE8cwvs8OM628WpVxopcB33WL7njEDzjOUZGyo6oAmXnbdzqN07ROuTiY
	 oaSvxOh3b7TCSg/Iz/VfJQDPNEllCJwunV2l/do524k5yGaAZqpyCCanS5foUPQa2GDlG
	 /zdV+Ix6Lex/D3sBN+w6eaERf3yHjtwj76HwI/8D7+/c2p4pqHQFg4VFxyrMCTGZ7lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=g1XQWcw3Ud/jWj2DBXw84U77kFh6d+BrNQwab5+Q6kY=;
	b=ZVq0EntlXsVjgryhUfsdhbVJb0wGpNtA4WCY0imAiuBHfL0x+7HTc9gbZs88VrB1ZkDu
	 MdfuGUFJdc+LeJ9XLzBQaAPBk11iZpfjtHrbaRIJSWb/0+d9FjSMb+rkk5UnAJDkIcPTj
	 vrE/fZbDf2EpJldxpj2zxBppqr38pk+aRyjAFCq0hgTJVutzFl9ddP/FVJ7nCyRtCKraP
	 lY6xy9lwqWe7IQu0iL6PqIgPN0yPYEbCRvmAzaG46nz8W4CHC2qK3+IzrI9SoqHeAWMG9
	 T13ujGGR3qiUg8qNL8BeXCIpllJC9zoT6Mo25LN9lqLUsURth/mvwSNVixmGuXSBAOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796588455;
	bh=g1XQWcw3Ud/jWj2DBXw84U77kFh6d+BrNQwab5+Q6kY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=L+jF9Jku8kAwi8UhLxQZEzn9Qya0diktjz2tOji8cwkKTE/a3Wb9r+Ulkslhxd3hM
	 MEpjxILyQr+eHXS5ASaQkJ82/NtZbBay0DB+Hl07ZF9m1IGn360DCjhlGoAQg3PJ1n
	 Vhy8fv7G713BrBDxtZ9sYCtz/3YMBzYlu1hjY9UwjLspmaUQyT+8vMQD/9XecQCevy
	 Po45M7Z61Q8yOkaC5q/vXP9fwx0Ovj0cjPSpCFSnKqdV+v5IY5tdWiqG3bWZDPuH1L
	 7ksEYuoozDET6OcmRyCCQTwbbHKeQMQ/kyYWlrj2A80HXECqFciqGwAOAEQFPsNeRd
	 3UF8/UQvwBvZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1AE180FDD;
	Sun,  6 Dec 2026 20:20:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CB8B325
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 20:20:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DE90D80FDD
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 20:20:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cRjJuU1L-VEn for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 20:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2F2480FD8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A2F2480FD8
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 20:20:50 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 4C2C62003C6;
 Sun,  6 Dec 2026 21:20:47 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 06 Dec 2026 21:20:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 06 Dec 2026 21:20:47 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261206185434.367808-1-ps.report@gmx.net>
References: <20261206185434.367808-1-ps.report@gmx.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <117ce1e05d3d004e3fc4c3b809aa0380@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v1] package/xz: security bump version to
 5.8.5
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 19:54, Peter Seiderer via buildroot wrote:
> - bump version to 5.8.5 (for details see [1], [2])
> 
> [1] https://github.com/tukaani-project/xz/releases/tag/v5.8.5
> [2] https://openwall.com/lists/oss-security/2026/12/05/1
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
