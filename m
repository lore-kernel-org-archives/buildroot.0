Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D69606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bzk6CYJU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I9tjfizv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B4B660AC8;
	Tue, 22 Dec 2026 18:39:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nL_qZtV_-w_M; Tue, 22 Dec 2026 18:39:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7644E60AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964753;
	b=WV2ooM6W77627qY0n9K4Vlu/K8ygBObXibrZV4DDp4pkie58tPLa2Z8/cPyOiqZ28x+7
	 UWIdRrrg43RYo/yo+8YGVFBlM8i+okNf3fgMPipaO+/3wIN+TPiBWBLgjgO82oilRMSJW
	 ar4oD/Q6bR444pXjWERvf0bWCm8+9kFR6qgeXcSp+csiwwkgS/dUIFe4p8pHfIFON+/vJ
	 Ag1LIENukzVZmn+AX4ymnMkYO04BFucGzKa143IlC5OBfrRDQKqF/InkX4SLQm2gw8csz
	 tjlsPsplhNElwSkwScuDm3CdoQ7tI23+bPbsMBGirm5Z5ZL/PsaprIJFZQH6waQERXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=QZ0SJPgMA4fVndFPN/guF2kv8EYJsPV/V6O3CH0k3rg=;
	b=FKlmTgtWVh5kbHJ7I5nUw+rejR6uBVXIaF7gSKojjfXXxLeBO7LPfMVw8aQq2INTXHH8
	 xyW/4S7IKWfw4rku33Su8rr0Fv5edd08LHI2O+ndEKMvWOob1mYWyQFstxsk0PpEEREsc
	 uACUWeRM4r/Uu3f8iBkY2I0dlPwzzqvy19mOqDUQ/rfM79iydnHQxgF8xuuROtUDzAuSG
	 PIH+3FVpDwgoLusOwM9XhNLjWDWfV0UwI5xKImoUF45o5sSKU1Iqf2KyjZYvDixf8kJng
	 UD3Bqy0e5XuTj4AJPaHuwu7QHHrD9+oH6fSCUdX4iZCacj57u0MT0GVtuAtRURndVUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I9tjfizv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964753;
	bh=QZ0SJPgMA4fVndFPN/guF2kv8EYJsPV/V6O3CH0k3rg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bzk6CYJUrkxyl/YfxqrE0lUcSRsJO38/FMlZQBSE3r6ozX7p8Fp2TUqt3BocamiFS
	 5Oq0KZV8nV3SfL1JUJ9blj/n//pHwYxv+3c+kRwGAu8oOSCjcht8gTSY0q7ZhzFyor
	 LDc8IhEM6L/erJhPCk3MBsDvU2Hv/LDbmptammMfxVlqcSkKY4DK5WnUF0zCGAtQeo
	 N4JONF2HnoOAazDHk7XRqd7u0qqqWUk5wLzj/Ij2OCSRH91Rvsm79WH978g/DXHSLq
	 RyPy86xXRTxofcRKs8SG5UNjOFgP6TkoWb9w5qQxoAm7hkD4Q4bCmW3+0yT8/SjJix
	 ZEypHwdDG9b+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7644E60AA8;
	Tue, 22 Dec 2026 18:39:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C16A352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E56060A9C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M83AqDj4jkZO for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B63E60A93
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=I9tjfizv
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1B63E60A93
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:08 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4lQxAW4283fQg4lQxTXFw; Tue, 22 Dec 2026 19:39:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964748; bh=/bsorFA/0QG88SGfkSRFviCt62dHtb/CJ2UcItTdKg4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=I9tjfizvMSfdWXaGRN6FFtNICb3NRDmxxLsGM9NZVPlROoeTMiocmgQ070Q/Yfntj
 g+H+OFPX/ArAJxBb/yUThIxX3UAdF0KA5mPJU/09aEmeTWTDnMstRvXZ1BBgttPXBq
 9jn1cdzfYYrHyeYxJhe9hfCCJIvbIc9CQdCqTPMSs8m2R/4D8awKSfhJA0Fhq0aN40
 YA8FY4Jk/RKtBFzp2SjlA+Fjo0qmrOp0PPWqf11wl+X4SPdQqLHizybveoA388xW9o
 xtZyaua53ai+fEJnN3SofS8IYmc2IIHO68OENwEPywDSrQAFY5fXjhFkhr1lbg2jIQ
 9YvY4KIsHHhvw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:08 +0100
Message-ID: <179796467251.2252777.3456997141788825448@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428202308.2045378-1-chakrabortyshubham66@gmail.com>
References: <20260412180902.86006-1-chakrabortyshubham66@gmail.com>
 <20260428202308.2045378-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPkrppHylGPKY8JGGP5aPzPtZx5r+zkWzwnUQdk0sWWfPiET9jFgHrW0Fe9AOsxRfnYvgu6dT0qDnpkQzqmT0+17XpEPWUytik9E6/IOKfDS/bH+0RlE
 DDuvNlEWUVQLk3pjTjOoHFEhr4MeQC3SjLrrTsUKjMyFYJXWg0twyUKju2FpLmZ59eGyKGyCqSrHmZA8aR3clnbmPQOy3X1Kc/KWHaU9YerpgPVHh5nPy96U
 +M2tyDPRl20xdbEHCMjmD5affxoJMWKke1SA47IGNsE=
Subject: Re: [Buildroot] [PATCH v2] package/inotify-tools: bump to version
 4.25.9.0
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

>  package/inotify-tools/Config.in               |  5 ++

The diff only adds a patch and changes Config.in. The .mk and .hash
updates for 4.25.9.0 are missing. On master I still get 3.20.2.2, and
the patch step fails with "No file to patch" for
libinotifytools/src/inotifytools/fanotify.h.in on both ARMv7 glibc and
ARMv5 uClibc. Could you include the version and hash changes in v3?

> +Subject: [PATCH] libinotifytools: fix fanotify fallback with uClibc

utils/check-package also reports missing Signed-off-by and Upstream tags
in this bundled patch. Please add your sign-off and a link to the
upstream submission.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
