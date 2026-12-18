Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D0F606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 10:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BGrMRNun;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Z2vv91TL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85FBE60FA5;
	Fri, 18 Dec 2026 10:18:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AhToXnlb7zA4; Fri, 18 Dec 2026 10:18:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38E61607D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589126;
	b=Rij8Q+BuP5C4BptMEEQR5vXAw31ot6R421AohYpX439tBLk8Qf8AIvDJJYFoun5t2/1H
	 AbtY5pfbcLftaQdrdAoeKO4dcYWMaxDi9cANXGGdco7SetqW+uVZEmeQdnMqjx2SdBUeE
	 /cqTjH4VQ/zD9EyMjxa/h70foF68WvzF8ihZ08Ull6aQjFZ6ivzwbUwteGayfSRqQMU9b
	 FDQaXwAl6ovJ0DF6vOiBTKfwrQ23GJa9LUDV0kFoaYisF7gpH8a00NB77IM47TYx4yKAJ
	 Ly8ITVgKgh9ZSMaU9tP3Qjog3MGUFmIl1ubsJp6ALzwOYWy5X0jRTEgS2E0YqwjY6vQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MqICTotn8D1FYKijzN3wFw6x1ICDrUhvbCDueknaBcE=;
	b=XOiJXL7F3G2j+1THRjo7NhKRFSybUpIleEen4pfNZ8DyX581MjC02wTQwSrd5MiFaO57
	 9v8n8EMqTAiziJBSqCflkMiBxrQhDiqZKSP6LjllNEoWoJ6jDJUS4zGz5t/ITCzqecXam
	 c+WPZYikh+6kCEGcg9vkyOIMN1kL9x47zE62F5D6/i34ZJtU590bVRg39w6sfO81jMOnz
	 ljbWQ/j6TgV/DgORCcvuNmM7u8l6ac2L1FCiy6X/m2UQWRXctiE7H0bPQFNWTkJCZhXPt
	 57NPp8o6VhDHnXhqf8egoU0jn10waq3pTtTh5N5W5XvvgXKssg3XNS7ecqn56UFCd1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797589126;
	bh=MqICTotn8D1FYKijzN3wFw6x1ICDrUhvbCDueknaBcE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BGrMRNunD84/30wkEVbfHm/44JWwMHSZK5/iSAw9kQSj0DMDHycOb6+C30NHRTNyf
	 SggwnAmzKIu1WaM56ednja5uxYWY0cUQbtlnOlSraX83q3znnmjE9efahdHUHUy74Z
	 LJX+tlDD5mDU91gOJieblMmm390VJLKaOyX8DfS6J5EKciB+NH+ljNgh+9FidxFozn
	 bfK5zCWeZO1QdvP91nkAaTAMfDDU2IvHiSuWjIyDFYkVYJwTj2KGGc8UlPsLuroVTN
	 xxSiSdUTQgkBjjfTt0Z2urRygRZNGNOdvYuUPfjlgxGAvCGY2g3JUX1TJ+DQgne5VP
	 FIALpe8FxmMiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 38E61607D4;
	Fri, 18 Dec 2026 10:18:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 484002B1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:18:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 399A2402F5
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:18:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kKA58myihk_8 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 10:18:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2971940128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=Z2vv91TL
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2971940128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:18:41 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Z2vv91TLklnuiq2VkNcX6QxtBRhUWuHwhJPBakiOyPgJplGWilzNg8BA7pNug5rp8NGBliJ/C8I/BQq50+QiNQa2lON6i9VxIYJo3WhFtKU857lRdy9Q3YqHxgZ3RWCSe5E42XBEUXCWSIE4o/RjzE98q5sym02GYkQ6A9CYQcv7NBwDYTh8D04KxrEU+WY9Cm/6opbtbqMey7gMJpiR/g4jYelv49Y5nGx0QIbXo8A5wfgWhDlr1UbnU9bol3CqxL6ARxxQHjNAdRSE1bpirykQN78wtidaMAB1FVd41qg5PL5QKZPeyLLG69VoWVqYofSmJyynqDc6MUMnNpfCNg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=BlW+aw1AYcxz+Xot0YGYQ0ECEWj+M2Sa9XhqiQR+gSU=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -305836565; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 10:18:34 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xeV2n-00000009x0Q-1eja;
 Fri, 18 Dec 2026 11:18:33 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261217103601.264098-1-mika.westerberg@linux.intel.com> (Mika
 Westerberg's message of "Thu, 17 Dec 2026 11:36:01 +0100")
References: <20261217103601.264098-1-mika.westerberg@linux.intel.com>
Date: Fri, 18 Dec 2026 11:18:33 +0100
Message-ID: <87ld5mhoxy.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: update my email address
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Mika" == Mika Westerberg <mika.westerberg@linux.intel.com> writes:

 > My @linux.intel.com address will bounce soon so update to use my
 > kernel.org address instead for tbtools.

 > Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
