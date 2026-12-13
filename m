Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0985F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Crp1HO3k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DAA3140603;
	Sun, 13 Dec 2026 21:28:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VYpcQbejzrH2; Sun, 13 Dec 2026 21:28:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 12DA740587
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197291;
	b=qJwLUBzqkq2O4WuU73+RcfwFtFYyqsOSFZr3YuEfkXPgAY4CtVNa9PxNtvbOee1bEInW
	 s7PGvqc05U0WCSoq8w4f2CJVNPgxUu3V+leMgqXk9FtSsoikOB+N+bcEZTz2dja1fiWiQ
	 rCT2PImogEbHzb97r4ucZw77g3z/1Amt7NBHfhFWrx78hXtm7CfuAaYP1P37LhMtNR9BS
	 TDLWW5zlkif6hRT8lJ0bCBGwgaXCp35fi82hUWFPg9uPlm4SDBVxEJQCspDPCDqI4pszH
	 OzrsGi3oDCZjkKs/YJDtiPvdxhb+apal0vCh3MTT/noTCoJooSxez46TtbwSZK2cthA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=JIZCBMQO1KcYMX2XvT6wbxJwrCLc423gNWUGbRNTamIbOLSSBAMXJmabhFG/qZKjkFXb
	 Prpcuk4bNgTmVkdrH/t7wex/ybLzhTJTeblRV8cK+Z2v6JWSk9DJQyvq/KN4UYvcd4uNZ
	 6E8utS0M40GF0YDlmKc1vKL/d7qjv74n/DbihkrYx958+otEkwIxsxBXIrdQS2VZNu3H6
	 wzU7Bvd9a+3jwM7ZivtSIwd3xnlYDH7xs8sOoQkgaXzk0TnxrPi1LdqQwnpuWIZ7aiHbv
	 6bixwEczdyStCd/cXT1jundYYLFk4caPU8MZXcfuAYYvkv3eF+rY8KHEyf6ZoLbCUtg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197291;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Crp1HO3kutiW7jbDotNJ9dCCMt1M/7TKmCFew5uvL4lTBmEEqO+SmsG1xnGoSOtmN
	 y8S5N540xhN5VCCtb5UOWetqmfUE4OfH7DEJrEHE9YUZglwLstQdjna3an7t5dGq1Z
	 UHxeC58L25z2CqplLBsjlppLPyk1M/JVkYgDrIS3Ck94JZxpeLzuXgzKPNd1xOanPc
	 p+RDaJJFvNpfQd90Q/02NLfLybZxQkGpnZeDx+Wjmd3l9FGCsnHRIZs9pb9Q6x3FEv
	 wy05w1XibegQdZe7rPEkbYTECrKRFWNFrfEjh1vD/EzNS1nIzGNPG/SPbr6k1m4Vhw
	 H08U04OPorEZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12DA740587;
	Sun, 13 Dec 2026 21:28:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E065F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0FEC480E04
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 77_XZ1ZhyA1c for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:28:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F2C780DD1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0F2C780DD1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:08 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 13B9AB00535;
 Sun, 13 Dec 2026 22:28:04 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:28:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:28:04 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Joseph Kogut <joseph.kogut@gmail.com>
In-Reply-To: <20261210223840.3536640-30-james.hilliard1@gmail.com>
References: <20261210223840.3536640-30-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <173712fa431b78e1bf2cb201a643e719@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-sentry-sdk: bump to version
 3.1.0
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

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
