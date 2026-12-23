Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F4D606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oLCacGVZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iYUvQjf+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87E8480F77;
	Wed, 23 Dec 2026 14:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pB57y4b95i8C; Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A998080F90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035028;
	b=b88u1dGIiAoCj1KQX4amxiHDcFYopVZTZqldICSctrXQl7JWZB3D2+lcvRiD7sKS/Axm
	 oLeC1UW4eN2+XQgUarzaVP3LkWMvVr7TGVCoBtLMpVNPsK6qkh2xgsFgSKLrBs+PU9c+z
	 h5AfT+D/QFUrum6z7wbUJQ0qC8Xd87FW7T3cW+0fQFWkiNvZwna82Mtw1Uo15RXWi47xD
	 601ENp8k0tPEfCl0wwOhlgyBxcKKg/FHQY4eAp8jyBcclXe9U8O52WS2lBBEb9tt/wRBW
	 Jf7+4vY2TURgBe2AICgEWLHjIAaX8w1CC+fHnofs/qSX5iTM8SOZQrkB+4aPnSBw9GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035028;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eaKK0vLuwum8xOugPI6levQbGbyS3fXvoi2CEv68AqQ=;
	b=Cbc6z+lzlNQYWQZ/AwL/InRH9yr28H+jXJB6kmWPpfJ2AJZQVAagn9B3ji/J+WKBE0tG
	 j2Y1Rumb6XqpcQM8JlD6F8YFkEHqnSV46P3e7DSgOEHDorHFbnZH3uXW6Etf7t4ZbfA/U
	 btlsETYBm3x/aPFlkiPGSGbChQGhNbGMEB6N3msmJyEBMcIs/pVc3M6lkUKFKeGlxJ/ni
	 TnWimzztrV8zjWP0pfbIkWPFGzHg0Zuiix571HBIBtAkDAMOrDgDjik4al0+TN157TG4m
	 kO8htGRsjijiryp7nQpvXvXqm7UDKpVOEbHHZntSHuFaFGC3x/sR1z5Uh7CHY1l3IAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iYUvQjf+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035028;
	bh=eaKK0vLuwum8xOugPI6levQbGbyS3fXvoi2CEv68AqQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oLCacGVZoT5g7Hd1BpWWA5XTpzOH8UWEl3IF0M0obH4Khvxc+LyB9qzghTNUhuGlN
	 qpaeqGQgOXvj0pTb1lDnIMQEeVnfM7IsyyZdfbVxtqzd3bEy9aThj5luViqY704Mbl
	 SerltcP9U6cik9lBLw89PJaBQ4hUzVyD2w9o5T3NHZwIgB29qFCymgSm1aKKTTCfmr
	 NaF2XpkhMeRUiUGtQq7pJs1yZ1i6dCu2/nt//o3qreiYn5Lxq1lrSV1yk4BAcUQFDw
	 gygmQanJX4aucE6qCcYu9tpiFyu/uYEC7a0dtZmGFYCzOwwkkaey/ejF1cQIcttOPW
	 0rBC/J6fMYBtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A998080F90;
	Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DB5FA330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC76780F90
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ry2voVtn_Ud9 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E785F80F77
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=iYUvQjf+
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E785F80F77
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2vxWk3UV5J9gN2vxGkLH; Wed, 23 Dec 2026 15:10:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035025; bh=J6sGBLirmTnQ7T4bRBjSJY1HmpwUslxqFZQ71HEe/eU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=iYUvQjf+0zH8NuORSrADtMQFepaTZH2nsItkjDrhpCuxKZYdER0MM2VZOyEJi4aoP
 60RO9DmsedT1H6/nFjC87YhDxxEb4tRFRruuXqaeTvVc6LOAOEFJLX+xBwLy50aCuE
 FzYkMUEqIiZnn6WwiVWQoNLjfxFUWCKBe0UlciA2Ojof21N1CYJyegy32/UatDrGkm
 cfQ/UFIOHxvIm/CwGRp67dGBYmSIppgxiDfsFA8ye7qXsg30/q8HljPsBnvyUSoo81
 1RUu0UeyhaHd3RwWi2bVqi3SVoGNrah6ONrg1e5BmPkuEInJAjP4DcXaQ/1QxMQOXm
 DME6K95rqjtOQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, "Yann E. MORIN" <yann.morin.1998@free.fr>,
 "Arnout Vandecappelle (Essensium/Mind)" <arnout@mind.be>
Date: Wed, 23 Dec 2026 15:10:25 +0100
Message-ID: <20261223141025.3536276-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260825214203.3708181-3-thomas.petazzoni@bootlin.com>
References: <20260825214203.3708181-1-thomas.petazzoni@bootlin.com>
 <20260825214203.3708181-3-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO76qT5O3kNQlew/PGjrr+htpOR4bcTEQKKmCGFKSZoqURxa9y1G1zGnH6r0MCu4WZwmqUDSG6RLKkQ/JHiNx/zMY6OvM1hZHJ72FSuxo8N8nXTW2mrD
 rzkTct81aAAwnCu9WG9aZUdUFO5BnymkNHyo5JZykzj/q8xiGddletoc28mKGnxE2u/DwlBXTtFZUL3+RXlOwtfpeLgwNoMiCXuO4dGUUkLVriTWu03FKX5r
 HP4n3EPFLQ8w5/4DPqcM1qg0R1Q6mIp2O6O/YLIdrWqXjc6p6AjrUNl9jYjhjdUHP3SXaPPpUn5tkIfhDm7Vc+UKH83FZMu2XFxErPbcJIU=
Subject: Re: [Buildroot] [PATCH v3 2/3] support/scripts/check-host-rpath:
 rename to check-host-bins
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +GLOBAL_INSTRUMENTATION_HOOKS += check_host_bins

I checked the hook registration and script path after the rename. The
remaining mentions of check-host-rpath are historical entries in
CHANGES. I also exercised the renamed hook while building host
dependencies for Git.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
