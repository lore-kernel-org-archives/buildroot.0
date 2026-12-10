Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F317606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AJ+9VugE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RPOESjew
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79B0360AB6;
	Thu, 10 Dec 2026 15:38:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XfUVHqrgoR2q; Thu, 10 Dec 2026 15:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F51D608D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917093;
	b=cIRpFNFabOCleMvpsLo4Z89kLQF6e3Mef9EMJ/zSo6oDm0TBTFn9HKpPtNYoNG4FHVsG
	 pTIS++lIduHlAGAe0gzETYwQ26JSTiRp8ZWjRB+j+5+JAMBIgttW/THS8eG2jytlWndIS
	 yMKYezp21T03isaHyRBLb9mibOOKPaKWgWk+b3EiFoi/bS03aISMQkeufSLyomEG4uYZB
	 KjFPsiiVTaGiveHUHGsL5JI8s69t7cfPB7MOl9S0tFCzj9NynK99Yh452KXeIci83gi5H
	 7gfsefwAUD3kmWKwxkN91GIZKWN94Q0i1PF9p6pQjeS/5AJfmVzOqzfJEhhwheYlHEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lnGVZPOZaqefRr/8tyKeKqIIcCeFfPRUs2YI8qDnFGo=;
	b=p1Hxk+Ho0poUEYYP0QNs93SzJPY3C2JD2F+kMnZuucNCqDyZfIHunrMGFE6C3mDwdmI4
	 jO04axxcw8UdPgP+zZ0HhMJtPFs9t4gLzLUQTz994D/dnuJc4wGHcci8I4renc7fbZgol
	 WY+gDno9US9e9k8AvNP3Bc+vjbu9x42V4r81GK+aU7d/skw9BGTafnLq1WYlByBJ/kg2i
	 E/HW8LbzJ8jcsusRKdUvu0PZBJr+OfMJvAAmp6Xi4aDwSldW7/x6dZzQu6043PEExYNOx
	 VTn3ZrsC6yKgTzY4ms+Bj3z+lf1B5sAS/YA6zGodGaQk+63W8MU7T+w6UdRcGPBo54w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RPOESjew;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796917093;
	bh=lnGVZPOZaqefRr/8tyKeKqIIcCeFfPRUs2YI8qDnFGo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AJ+9VugEHPeC8Z/+6fI2gMUPB1MXaOAF8bSzNTvJs3Ppbl9YE9qaVz1sz9NUc4Xt+
	 xXQ032pcEOknOwWPNQT+K/gOSfvtF8pGPL6b/lvG2jbMPjfF/rxvnA6NPm9l3RBxh1
	 8KKaXpm/cxobIG0Ii1FwHx63Li3zyPRzMugnyeObVzrvT9nwEVTGJXoIM3OEiKlXVu
	 tHxlIklRTBn12smHMbZNQdYcm3zL9xFAybOVHapf+Bn6y+CRJXHKTcgnjZS/3rAr/d
	 kuBapZV6TyfMjwpF9yAQwHA/HAijP9gtQmzICMfi+W31TvHWuug5TG/oAfbcMjTCaY
	 zqvcB+Zj8yY9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F51D608D1;
	Thu, 10 Dec 2026 15:38:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2779B36A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DCEB608D1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TFuvWNU5Qxaf for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:38:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03CF2607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RPOESjew
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03CF2607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:06 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgDcxdzFx6VShbgDcxXome; Thu, 10 Dec 2026 16:38:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796917084; bh=/FK6dt2jpVTDsbuchzWLGXMn8d+C49j0vFA4Ax+BI6I=;
 h=From:To:Subject:Date:MIME-Version;
 b=RPOESjewyx1aR458GU+kxsIbGquqdl5oEW75vOfAKx11m98iWPVfXRUot5T5iwN4g
 8tdT0sv1B69BPx/KkLHjmPM9Ky5VbaQovyRIPJEum1tRwBP9LMGMz/G8jaiFcBi5Qd
 nyOCgAAggXRf6TyjSiyWguoz3Xe4zqFzDDgJtxGNS8oEaEfatI4tuV6dWBHs7TE1Gh
 3mVHdh1//M2YH+DtI4/S+Ow7XwDuESsEB2U0rJLmJJWSIVTVCM7iryi764QIbatOVi
 b4pw87d6rBzK/R7MIWEACflg3Rr4YnUwh1HLTifVj2ev6GSZpVpRjiDD6jzB6X6qI7
 00SSXcji8uEEw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:38:04 +0100
Message-ID: <20261210153804.145379-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260310180748.3875429-1-bernd@kuhls.net>
References: <20260310180748.3875429-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKOKFiris9VT/aeMu1mGF/liUsikF3/ed/B0AY2BtstWrMZMwua956hhNlWomf03/O0yQyvW2To9VgMhWRpiAHxVnGXznz+rzDhaHQFiaeumB0alYmof
 W7BweouIoZbfrDoN/MOGlnWsP03rjCuqrrZsWXxbxpnfB0XMLCzWJLquxRm9tYVs0kw+SaMLWxfsCFv0A6jrFeZOeNIS2ocbhApTQpqD5P6kVQcBfshQ+EfJ
 fO34rLvg3cOmABFrQfPbFQ==
Subject: Re: [Buildroot] [PATCH 1/1] package/pptp-linux: fix build without
 pod2man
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

On 10/03/26, Bernd Kuhls wrote:
> +# create empty man page pptpsetup.8 to avoid dependency to pod2man
>  define PPTP_LINUX_BUILD_CMDS
> +	touch $(@D)/pptpsetup.8

In the pptp 1.10.0 Makefile 'all' depends on pptpsetup.8, built from
pptpsetup with pod2man, so touching it makes it newer than pptpsetup
and make skips the rule. The empty man page gets installed, but man
pages are removed from the target anyway.

Build-tested inside utils/docker-run (Buildroot reference image), with
pod2man hidden from the PATH:
- master: fails with "pod2man: not found" at Makefile:51 (pptpsetup.8);
- with your patch: builds, also with pod2man available.
- utils/test-pkg -p pptp-linux: 5 OK, 1 skipped, 0 failed.

Nit: "dependency to pod2man" -> "dependency on pod2man".

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
