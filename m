Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0444B606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GOFa9WW3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D423D81EED;
	Tue,  1 Dec 2026 22:26:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SUwUQRWDUw_9; Tue,  1 Dec 2026 22:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1632981EDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164014;
	b=thldmz/IxBTS1c9gcRhJaV5l6Be301SxNYlM60NR+AZ9kFYd12VePMq/5WzyQNqH8ZyB
	 8obkkUHZb4a4H05xVNvDjJFeWWbz9BJF9oURPI9f4f3xuDqPgJlpIqGI4xOvFdkMT8ZfB
	 zCO3GAz7Ypa730+G/H+Q0k/Ct2djo1ETa4KFtZtQK/BNERTrrYyzXmVWtA/Sea74uiiXt
	 dXKPyI1ZX3RUYgtX1zSFUkOB5ofL2SAsNXYBOUdskoD30GaaIVwuR1ro7+VHCdzuCTEBT
	 eSihHfO6DeDEHC+z7YrsyvyWYtyK5exO56aQc+Ti0HSYk0XLJB7k7rUKEHymrAot+Rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=j7Meuj1OXuUH7yvIwQbXwQVpEWI50bbPwIKhmm6PY3g=;
	b=Oh0b57YaGUtAoXbYXf3Ah758DA5VUNMQ2O8Ak9WeQRhR2CMHx9wAWgqrlxVM7dTgLEXZ
	 5Uk9j38ht6Ki+nkQg5hH16jVrk5rNYkVdo6TrK6BPaX+FftVJT96Du1PbIhDsfMEbm8NI
	 +fpdFkXpf3edhKPj7HVTayX1HFqq9HbBX9t2ANEXY9x5nUgDidqwRdqWPr4hp9oY6vReK
	 +4M15bPdeE3DjBc7/6UBfQ+gSL9+wHXodEI7bAcfVQZXuzO81JD9eHASCDWaJfNpbGk21
	 hgUPO+G2aPj23yUte69Xk/W8RemTqHWB90rg4arEcPxfT0BztEg+T+hm5JCsAOryzPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164014;
	bh=j7Meuj1OXuUH7yvIwQbXwQVpEWI50bbPwIKhmm6PY3g=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GOFa9WW3lj0v4W7YXNxfepDoEk10FahyEsl+CNAxbRCHcRBLDuR38i4QmnuNstreJ
	 eyZ8a9nI11hi9DZeuSntjbH0kPOEDUBOcvRo4RQMwuUmS2tETosCC0z/TsBWiqQoeR
	 M0sHhUleCt4GMLO9pWwgeLwlIJgj4ZdHV5XGoTilvThyyZvyliLx2bvo0QFMpwuXo/
	 oG0KCm8GDHtsaDUB6TWID5kXQT+8I4yPe/Ew2guxeR/FsZnkUHl84S+Nc2wOtOobbE
	 HBORYS0DfkM5rahwe6NqSHiRPNho7BHJuHf4lW5B7hWeFXCHqsaF5DAvCQ6gR0j+xh
	 SPZKYr9PefvUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1632981EDD;
	Tue,  1 Dec 2026 22:26:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 816472E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 735E7408A9
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ealXICpU0qHe for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:26:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9DA2A40550
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9DA2A40550
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:51 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 72E2313F861;
 Tue,  1 Dec 2026 23:26:48 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:26:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:26:48 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-5-james.hilliard1@gmail.com>
References: <20261201020116.1873731-5-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <fda2eb30c95c9e9eed816771f2e37371@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-asyncssh: security bump to
 version 2.24.2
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

On 01/12/2026 02:59, James Hilliard wrote:
> Fix SFTP path traversal, X.509 trust anchor validation and handling
> of compressed SSH packets.
> 
> https://asyncssh.readthedocs.io/en/latest/changes.html#release-2-24-2
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
