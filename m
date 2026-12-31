Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630B6606A688
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MTjPSVoM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BSWhhqEN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39C8240626;
	Thu, 31 Dec 2026 16:12:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dx8-0FLRZfqG; Thu, 31 Dec 2026 16:12:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 41FB540608
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733560;
	b=PNECpl3E+lWT63lbAXvCBVxRKzIRaX4sAxZjbraRhW96OD+7cgrbDAjgHbR/7wQ+nLKr
	 2PtEI6xiXGqtiv1W33MaRDaplIZ0H9mKgUJc5YwhLaN7vqnN1Shr81k+RWAbyokmafS36
	 s2sCwnaMhj+qrwn0ZfKERPbNL27HSXxjVw+TUZDbnJX28F2qMVTpo15N0UHEhhagM7TL4
	 Gh6p1whl/1glEE4VbzBCkePpnEfL2YyS7VbQPE1KZsB9ASbHEFGBNp9L2nhSHkJ6XaKUw
	 U3WeZc/V5CdiTtvtNyTlHbBlJltepyeF9YiWhBwR3Y6ZYBgZZDEjoMltMLDHMab1ijQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9dQzEF1ErusFPrtfCw/MmhRJUfNnxzmAIBiwFlD6BYk=;
	b=Dy5Hcyu+MdPIdP867pml3eavNQVeuJg5NyNQiOfNxQdZNLsZDRwUR6Y5uBmM4QnB0J6e
	 C4ViPmdZMpf0Jw6WCggWx3iVEKo0kb9Bl9zO9EsSmZdudI978yQ4EJVcy81urNwarzKqS
	 kpKshQs1u8KRvm7fOgm3A7sRo8GFvsjUBs3nNx+sqoXn8tLaZIkmDHgLL/v5EGqdvolKT
	 G+62slFgCny1BZfhbbhaDMz03LEKCnow9rvL5SgAw1dT40SG5i5qbQlS4mNcmI2j35tq1
	 KKwxcSxWAa2GynuGTcF3CovDvep5kNeZAygIW7ZLuaoxzk3K/KUhYr7w0AJtj5tbcfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BSWhhqEN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798733560;
	bh=9dQzEF1ErusFPrtfCw/MmhRJUfNnxzmAIBiwFlD6BYk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MTjPSVoMLqZOvzyDVerplmBtTwj27qnpwqxgyL1wX8ZKIXHHKbDQ8QF39ulTY1Z6j
	 DOfNYVbrTR1ToKPMXBD8Tgu3s8yktRjgfsubeSYXZbpg/rHAMNu1DegpinZxrik81Q
	 TzzKy3SYo7h6Ss9xs5SphFhkPJXSY6EsNBiyjNjNiJBfr+w8W79uHbNI3m3Oc+gZZ9
	 bWiMQYNNb9rF6Dlwa2FF/OnDpxtC+r6VBC/TzvwnSEdrtR2I54EKaEG21RcDs5WbQ2
	 OWvYnYhL1IIKYObqEzN8vf6PHtgXUNCQxM/iPZa2NoZO9lPmd3TlzhrarSlF58ess9
	 CvviGPaIKGJwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41FB540608;
	Thu, 31 Dec 2026 16:12:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 031DB106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:12:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DC65F40608
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:12:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qe2UmwpXpLNP for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:12:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 889FE40422
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BSWhhqEN
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 889FE40422
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:12:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jIlWx09J4LOpzjIlWxPn5R; Thu, 31 Dec 2026 17:12:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798733554; bh=n80zrcOKZSLnvUOyALyycOWzuHMs46bbVUSnyOYvY5I=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=BSWhhqENCxLLL2jPlxDUrPkoQLWbC7hO2qivCX6XDE7V/lkZXzN+23XkEvX8osM4V
 qFP5OicUgNlrYAjnwbgucvxRiUbYXhD3zFlVy88tfPFQR5yPMxJcgP7D4KrfHIzPV+
 EKCtKbIn+TY+QaXo2u14dBs+BMlgJJif/JSf3dUqYywRv2evjtN/kUjaW/GA10J7Vu
 zzGbBYavxKJUm2pNElDxv0aG79hL1HZ4J5z1KXnPrp4VmK0a7zlZ63DgcwboFLz0fu
 riJa66HDnfCvJ4oQJho0owoCkt3eoOV50n/IN+PRd1I8Sn0OD6DwIdx5VwQXMRqiO4
 3lPnWiFF1ChUg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Francois Perrad <francois.perrad.86@gmail.com>
In-Reply-To: <ay6aT_eUNkH70kqj@windsurf>
References: <50cf3688ccaf150cb81e1380a079dbd257e66e0a.1798135259.git.giulio.benetti@benettiengineering.com>
 <ay6aT_eUNkH70kqj@windsurf>
Date: Thu, 31 Dec 2026 17:12:34 +0100
Message-ID: <179873355467.890454.5042894215824352038@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD2rpRQE06O5rV0bkIoV/9aVxsy7J9QCAJ6P69lDLfeHCSXNLhJQx4PM6cRUGrRR/XJthJHVCsbML0Z5vh/aWgXASOLi10RlLEUD9FAv3JfdKZddkqMH
 LCrR3on4prfdEBuPJfOVHRJe2bUxCqjdcTi3Fe1KIDx5q4i6fRSPx2r/AyAF4q0OoGoqQ6IltWUyIojMPXY8+O7awlSdk19spDyOYIKvNH07J2FQcIKW/DB1
 8NYSJWkL5kqOPdleGRqHGjW3PsFclDrEGzZTGRAcbs23yC84pesrrvI5XCv06v2kgaQIgoEoa0tu7kJaA/KMvAJSEtyyJN0/RVDSCC0dWUY=
Subject: Re: [Buildroot] [PATCH 02/11] package/lua-iconv: store conversion
 descriptors as iconv_t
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> Maybe this is correct, but I'm wondering why the error checking is
> removed here?

Because it could never trigger. luaL_checkudata() doesn't return NULL
when the type is wrong, it raises the Lua error itself. Passing a string
still gives:

    bad argument #1 to 'iconv.iconv' (iconv_t expected, got string)

The patch has been merged upstream and is in the new 7.1.1 release, so
I'll send a v2 that bumps the package instead of adding the patch.

Best regards
-- 
Giulio Benetti
CEO&CTO@Benetti Engineering sas
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
