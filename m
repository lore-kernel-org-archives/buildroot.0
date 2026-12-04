Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C78606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dQJjXjG/;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=P6Tzpoij
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2398640DB1;
	Fri,  4 Dec 2026 08:21:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kMJrFKEXL7sM; Fri,  4 Dec 2026 08:21:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 52B2140AE0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796372497;
	b=EQZKQNcX7YfB1ZzNNe/juBg2JPnC6fKhon+ZU/OCK1T467AY+F9hEz1WoRRxRu4FCYhQ
	 fMlzI8cgb5Uego2BSCH9uRs7sUO0jZ6zJ2oBYpmtF3xhfiFOtrifKRrhaYsXdAHCYGi+o
	 5C9DBpkFiRGlWK+5X7DwOUWt7kyfeaGXMWRMvXc+IxptLhP27/1WIkIxDRUqK/n0MZ8tw
	 H5SwB9LWrHeLWbE0N+A1Dxy1WcP369HBdJfl+wFMWZrPiDZDiMHSSU0cjVle2wlhYHVsL
	 NC8tOivqXzRjqUGSu/1F8Kcdj2qf7IlhyCaxh+8IS2lugF730FLw0+tNyXZyxuvUV2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LK2vQSfpbFy1taysT+W6pmZMZLpPAUV0PybjvS+ypFQ=;
	b=hMMQdB9j3nk/j8Lvx3miC6cUvaI59doWEUfaiA6nbzEGpcjZQI/Q4Ie68e8LnvtlL+/e
	 6HuEzdt79c4Rojxt0kCcsnnvFJuviV88G0YnSLGAJ4t0G4MrEmFdYEwPPsPR6gv5hMWeC
	 88h8rSxaB+7zI4IS6YLemEBa81z35QpKmnprbhi5wX9hW1oK2iKExMcs1q/Q1NsMe8yJm
	 f81BNRkk/WaqtUJoZtWwQ3ywX5pmSholLFT70HJdpvscyAj70jOieTcOyeAvDsTs3A1ae
	 2DS8sjBCToRvY1/aGoiabTmP+LFBydtSx10MKnGuujcMuIYRskgHmgRVTumZq3YufzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=P6Tzpoij;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796372497;
	bh=LK2vQSfpbFy1taysT+W6pmZMZLpPAUV0PybjvS+ypFQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dQJjXjG/PmY04Ee83HlW7uZ2z7GX8JG3M1fR9Qj1xxy3eBfvrjyG91IsnIbXV3qJb
	 J1yy8VCMw1071bVFrfQ7ntpnGsTdQa+kJfWJho3/8NNmvUjRg99q38sXmwqaqLPtvx
	 3mQs2Cv7g+7mMNhh4CBwHbC+3LFlUBr4gNoW0x/t1rfMdNy4glrzl53Lut6XigbvS2
	 cOaMZSR/EScxrrDFamXNQIMtnljXSulQar47mRxoJ1O/+LK7HxWXeMVFxSFlTTYv+r
	 wxf5lkho0YT/k9FxUkf5n7Xgk0YDH899lC1cnv9wP48ZjrdJ0zn6nHeo6tRXJiPZk4
	 H8XmRjqZP1rJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52B2140AE0;
	Fri,  4 Dec 2026 08:21:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 03760325
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:21:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DCF0640AE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:21:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gqSXDxZgqvvP for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:21:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBB5140AC8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=P6Tzpoij
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DBB5140AC8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:21:34 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=P6TzpoijJGxvw6xFNlUOseAhyqxYJTgh3DGtlBUGNxbsGOOnfZ7KpaO/5BqlFvQUSgeMIPUkkM1S6c84bEcI5BQjZGXcVLnJxWnA262kNM+23tRFE5pprVXBy5PwOU+HZ3/izrGSBAazcAY6QWoCPcUsQawdmSBnsUwOgsSPpj7bcmPZqsl43ITS9PuIs31ubmYycAxeM2o+Hd9hozxd9/ElNR4Y7PJDYq7VYsj/eKcZSB32j5fYySC15EW+F1tB3C7Sx6vYgYxqwOSK5PLg14CLN6kFf4OKolyFEE1RnZrwK9QfgpbfNvyZ/E9gMSbXvCQVKs/E7OEeMDl6/aTgIw==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=5dsZ5yc7p9nRsln9MsutODn2GWD5ULVRUXH2zhlGS14=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1209723544; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:21:29 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOXo-000000091i3-1sgZ;
 Fri, 04 Dec 2026 09:21:28 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20261203210235.93636-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Thu, 3 Dec 2026 22:02:35 +0100")
References: <20261203210235.93636-1-bernd@kuhls.net>
Date: Fri, 04 Dec 2026 09:21:28 +0100
Message-ID: <87y0a5o3qv.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/tor: security bump version to
 0.4.9.18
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

 > https://gitlab.torproject.org/tpo/core/tor/-/blob/tor-0.4.9.18/ReleaseNotes?ref_type=tags
 > Fixes TROVE-2026-074 & TROVE-2026-076.

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/da2f249a8d3ba15a0cdbf4aada17a3241e8fe432


Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
