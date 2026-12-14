Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC5606A31F
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 19:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f/6kO9C6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=aaouIwt0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FF7E405B4;
	Mon, 14 Dec 2026 19:01:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iNyVCP7KGpfO; Mon, 14 Dec 2026 19:01:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F3E9405C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797274901;
	b=C0xDzthg+g8TcofIgPVOL7WAG4EYoC18rAX4M0DhvrBehIa/mlQluQUnDTeiI4Ss49BI
	 GnI4OCKsVhWCIlN9hMM0b5C+uI2cXO6jDFy/0yfgOCgqxpqktQpUlaGDRcSZdmSRQG1te
	 iws3VBMnryDLU6eiA2wtkhWD47ZbaWQnkAcpkgHylERAe46sI0hdyK+H8m6Na9q9tbJLZ
	 uuSsgkjv39oZVYQUGQdEkuKKLVKMU0BSeuv0gY7ifwQoWPxbhnOto5xVv3Kg2WVrxlpsI
	 Gv6xpctA3GoHj+B36rppFR0+YXIz0urZob3r0LhQLDe5TddgYhYW63zRDnW3x/GlTGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797274901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Eqz+62YJh7qEdIEV9sw53VgP/q81qsC+G2/ctVsJuY8=;
	b=GQbf7PC36UFrZb9Q+23xELjThh/CAhimSxXfUp0tB0x/JuGS46E9rLncWO8qWYmqZeeW
	 z7+tNSs0FiRUw+rJAhSu3ALWrIhC82T2S7m198CRlG3qVguI/BBpdeP3IumQLNYuaFaZ4
	 Pr7fhSpPZ+YDEt9SGkHbKBOqirpeMrzQbiHqcYxna/5SxOUcJzsVx7odXWQnFBJg9pvoD
	 MCpdF1SafVGgB4r4myVznvZYBsoYKgr4vV0L8GaT30vpkAcEw7l+bjF58Xs41aB8TBuip
	 AkJlCp+SsgLHmHW/yIerP/JSx7OcawttNM+yVm/PQssnt05TgVnV37FjqWZL1Q4MPXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797274901;
	bh=Eqz+62YJh7qEdIEV9sw53VgP/q81qsC+G2/ctVsJuY8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f/6kO9C6yONRl1DGtPvNw2roJN2W5XEJKTWzXx9xhxy8roOkL3txMuU7l1Hduq6Pk
	 OUfwDD5HKp9un55RnpyzrNBBP2W3Ulv2aIqmSIV1Rp5mz30oWrh8ejawQTBdm883FO
	 Zq3l6NGuLqyRM/OzKCNeqF1vt2pvMWSncrFE9c3ALIcNEl3IrEh9kfgyEe52FZ0i3r
	 H2cStmLfCPlB+74JUJ/P8jLqRlwIqeCvlzuUMbzvqdRiVzb0ct2RJ7x/F27nE9wobV
	 9+CvJL5szCqumo+puJ17HRscRYQNEGdHpWnonQTSXlCkzyDCi9Floz2t6/yP/uoSM4
	 l2mZE2yYfdMNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F3E9405C8;
	Mon, 14 Dec 2026 19:01:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D5AFA111
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:01:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C72E54008E
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:01:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9YNY-UuSd4xb for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 19:01:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9408440048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=aaouIwt0
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9408440048
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:01:38 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=aaouIwt0BqGUmVsw5Yi943sUYxiZEQZtqQxxSOzEnIAAcFRZYLnK8rO9DyI+Wxq+i5EiRuuniG+Mxh1UWbII/orhzTn5BLtxZp/kC0bc5tTlOkmkI/aDqgcDxljFWlIOobDwNJTtOTT4ag1B4MhWV2bEFevld+lhG+22zDvGOCfFlXaHBLsOD0CNAGmrXmjgCcqswxhDkXcAv3aDu34eH15I3imuOpdhNKbsGsOoKSCCuoXhPArMns2FDHNNoo0lk4NPpMeP+z6exUz98aWN+22GXUJmR5UVqyFGpwjLLCfwJe2LrubdvhdvYV9tStQbDkgCQ8cH1a1HDN17T9gqvQ==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=PHtrq6JFqjRDvLRzKy/8D7o1YFKvbJ+h2s1VVwO/7w0=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1667561796; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 19:01:33 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdBIi-00000003ozP-0uK2;
 Mon, 14 Dec 2026 20:01:32 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org,  linux-amarula@amarulasolutions.com
In-Reply-To: <20261214181038.842161-1-dario.binacchi@amarulasolutions.com>
 (Dario Binacchi's message of "Mon, 14 Dec 2026 19:10:38 +0100")
References: <20261214181038.842161-1-dario.binacchi@amarulasolutions.com>
Date: Mon, 14 Dec 2026 20:01:32 +0100
Message-ID: <87a4m7660j.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/cmocka: bump to version 2.0.5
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

>>>>> "Dario" == Dario Binacchi <dario.binacchi@amarulasolutions.com> writes:

 > Changelog:
 > https://gitlab.com/cmocka/cmocka/-/blob/cmocka-2.0.5/CHANGELOG.md

 > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
