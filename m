Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031B5606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 07:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XEBEKVin;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=Svzdj2eL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C39794066F;
	Tue, 15 Dec 2026 07:36:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mw0NFI8L-Nhb; Tue, 15 Dec 2026 07:36:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7F89B40545
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797320165;
	b=eJKmonkaiXssUUpRBI2M0SxRdmPDCpvx2KizSEooSf/rQ9qrcZ7N1e5+el4bIzua2Zp/
	 TV/o4k0IWl+paB/TKo9YbeeqPJeMHFu4oXNb0NiqhxmN927AlKRAfGZoOnVrOJRhdVW+U
	 7oWqJonFJWdXIuhUSkIRu0sQqLRikDPpysMdLDkQ6gUikCZFqXT/tF1q69DojqRGR7Wp1
	 G26N7iTzRWOm6sZvbfpFPW2Dm7f+q8Dez+a6Cub1scqMN41ipZNVRmgDOJ4BOuJTTFqKm
	 8aFAnKMCTTFAV3eQPJLTZvkZhedtqIZDCVervno7S7I34hdaj/A4UTuslQqIFdzQPDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797320165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4K7uB6Pr+YKelEvmDrdE1D0lvat0ks7NbZ4QlCPolDY=;
	b=df2p8K1wGY5V6AJw44oHpwwsqn3cPMiLakRTH/S2xsnnKkSkHrbNTmUVngF8B7G7XHKa
	 vei8YCyZ3yCKI4HTifiyS/LTKKZlWQ7Yx18q2y0IDtwNY2l/Vff7akzppzRadOvucGdDM
	 9/gGVcyrjDdcGDwK9FquQ2GEVdBEpJdGXsfuWZY6eEi8HxNHciqNho3CWrN+F9WoTqaDv
	 Vhq/HCfWJjAANTEhp1s8rd0dhcA4cjls/7Vbyn7pqhbUcsI2JeCvsI92263s7NAIZO5Pt
	 PGulWPET/udEp3gfI8jnye1Y7TKUUnjKQ6bHNfK1LYHt9TYYYYa9xrFYX1Wf7pQowbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797320165;
	bh=4K7uB6Pr+YKelEvmDrdE1D0lvat0ks7NbZ4QlCPolDY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XEBEKVinKZOhaNDrXhlZzt3ROfv9BpJNCc2u0fRK5uvoqdZUPmcb+PYMAa0R36wSd
	 2wAOs2G3l8oFf43ipOyNkVkT7SIPNdMfrs3BUSdTTBi63KjWvRsD0IDnXUsUNnht8c
	 HGFYpuqZs/H2tHtjpQt2nd0S7loPuqgtl9uU/3nvngWP4m5dYs3hoQ9CbDImCjLnwY
	 nWjKgV3ibblGKNtbC5nUfHa+il3DdBtyxyo2EhEHg5gmHHi2RkZetFD0d3xentgg2D
	 7cJkozv400kG0pUrhKOMk3bpR2anKdUJst2kG7U7LlitHxPXlvsREH9fx/F9JxlJow
	 fSmVYjDF2xwAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F89B40545;
	Tue, 15 Dec 2026 07:36:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F9C71A6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 07:36:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2008B80D13
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 07:36:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKtWQLJtetC3 for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 07:36:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42C3480CCC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=Svzdj2eL
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42C3480CCC
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 07:36:01 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Svzdj2eLoyOffz9VKjLFsxs0l/u3nFcotonBrZbDCxSgQ2M/C9dtXBx9q4VNe87skhF6HxIZizzgMSoBEJMVt7PefKzM1voAZ/A2CIG2wHYF/IEmgY90T/8Z2R1gQVaZ6uAlYYaNMG1CdwJhKNJO9BwIDujj5Ed7UHz2ZdslGk77Z479BVakiaTIOBBy+zrxrxPl6aWOnMopxChIrzrZbJ2xag5Un6pqy/6wcE1O4f9P6O9pcdGZ2OcvxU5CghUiZIdy8lsVNK2l3Vk4UBvTEZUlC8WQtuqygaRGe3HyV9f7IxkH/xGquVN95e1kFGBvo6JEDZsVnmr/zikAU5Bljg==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=djPTGQVYAq9t5guxnEPuSGSo4+SPo71VWjuKspGcxP0=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 300767181; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 07:35:57 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdN4m-000000042eg-0JBS;
 Tue, 15 Dec 2026 08:35:56 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,  Francois Perrad
 <francois.perrad.86@gmail.com>
In-Reply-To: <20261215011725.1103714-1-buildroot@bubu1.eu> (Marcus Hoffmann
 via buildroot's message of "Tue, 15 Dec 2026 02:17:24 +0100")
References: <20261215011725.1103714-1-buildroot@bubu1.eu>
Date: Tue, 15 Dec 2026 08:35:55 +0100
Message-ID: <87ecbjxag4.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libtomcrypt: backport fix for
 CVE-2026-146431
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Marcus" == Marcus Hoffmann via buildroot <buildroot@buildroot.org> writes:

 > Backport recent patch from libtomcrypt to fix CVE-2026-146431[1]
 > in dropbear when linked against external libtomcrypt.

 > The patch is adapted to the 1.18.2 API, where the functions/ macros are not
 > prefixed with ltc_.

 > Upstream commit:
 > https://github.com/libtom/libtomcrypt/commit/e019291702c064459ee8cbff57fab2098f7f518c

 > [1] https://github.com/advisories/GHSA-9q88-gf34-vpp5

 > Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

I know that the CVE is assigned to dropbear, but I still think it makes
sense to add a LIBTOMCRYPT_IGNORE_CVES entry for this for clarity, so I
have done that and committed - Thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
