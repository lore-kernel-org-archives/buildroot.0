Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F89606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RQh5SDk+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZgfvjnNe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E386E81118;
	Wed, 23 Dec 2026 23:00:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P2IPeshs1kOU; Wed, 23 Dec 2026 23:00:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1964B810E5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066848;
	b=gO7JVBIFzSRP9BUGN7E/5nPLnxdQ9W9oSRq9w0YEQhiOoreIhlodVEvv4oCqBbl6pNyN
	 yG0hEQL1AKVN6Dtjbg3G59ECnxeSduKTSAJRiBv02OYPrPVlHS5ZTh7hSjGaLZx+agknP
	 VN6/Tayip+ZEc4GZskXFYAlle9FSeia38E8IlsXKlTJEVHOf10T164woXlAIVK1WcMgYl
	 kN0uRiwoQbAZjpEyaPxjIow8fwsbrPK7Z0xDzsj/jxLVovol2fcB/Qm2V+biHdycNNp/t
	 rZsly03yTx6EIaQB7/PupwXd0FGDJo79Qfkip5yt+gfKoKZn+zUXfC9FPHUCTIKHvPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066848;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1El4zP8H0HpRmSWL02/YuGfmI0XgafXinwmAv/hKGKc=;
	b=IxtjZBCXEHXYTuSV46jUdvfBBL5qXGDv4ZnBduAXrD6/G9Y2kCV2NbyKUNchnxXDyAs/
	 bmuTNbpINBHEjFgbk0WL90q5QQYgZzXV8I4eWxP9rnicgG+MukQFR/P5NzwgUtPxRUUQX
	 VpCCxMfZtW4yokTmVisw2ZqNrCZeuT5H3ejfZFGKH8GpXwhdD5YipUufKHyptzGq4TJLu
	 RWrXnLOMZ91gU7ZG3yHfF1tkqA+QizA2ZglodQtB1uhiPyJ70V+9mcQMlWBZUu0Fdr3AF
	 rzoDgayy9+TWr0HL/RvD1OLY31iE12WZizo7kCmSfWiACIPD4f0R/5/1CY3uAiVuQUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066848;
	bh=1El4zP8H0HpRmSWL02/YuGfmI0XgafXinwmAv/hKGKc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RQh5SDk+76cVg+khNmBoSbSxiI0k6wuTt/VoEXV+eYMzOnie3jTsig4DMVujaFIFO
	 5iK2ZR6BhILWrPC9KN6Oqxk9LWoSy+Y3xxjNKAQOT47G3Z9R0Fue9ouFCKSgg8kKIy
	 T034FWnMfL6PDQyWVQr7cRDLI0SgqqDt2wX+27p+RVpDNSywyc4blQ4O6UhSZ0tNZ+
	 NA7ZKNoSDisVMAgMAmmIQjNHmsTKhk6d15X/RB/Q0eCAKeo48r30YB/nmFP8bPd8zg
	 l0uCxwWQ7gnw6ciLsmgIadzRtaGF9u0bsCPOhg6AqE+v/HdG/RM4nwo9SuvFgFkeTt
	 L1F75t4JUV1MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1964B810E5;
	Wed, 23 Dec 2026 23:00:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 37A2C6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2968D40C82
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kKnnPhFGqBkj for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 46D7C40C70
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ZgfvjnNe
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 46D7C40C70
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVK3xSigJFSE1gVK4xPxBj; Thu, 24 Dec 2026 00:00:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066840; bh=JUZZ7MZGr6sdjIXuLm4yFfh7yDzTNGkz7w2j80uSKxo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ZgfvjnNeJkDp2QMOWVfJDFcdAQR92DcJMAJMaVY6lMFly6CM8OxXSbrdiI3oIPobj
 ZAb9mhWak8SBWR/UbwaaUXWVZ9FslvHBkMQus2JBf9iw4GFDlGiDaqs4cMlHBYGTWT
 eJqc3HCSe0S7WfImYSXarbTZBfYVf21ARP9OgAPiUaqmvn2JOpraBNSJM6Ww03QOZb
 1WDqeqmhfAelk1fEk5RyRd1P7UC6jtpGxkRzXz4jj3HCjArmkZIomzJ19oENLwrEWP
 MLoq+3wmfWdmiJTwWCKy7jVgyTlZVVnSe3KOiJOJPngf9NvrA35X3l4ufkq6n0bSNs
 l+uI2Ri75rz/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250910203826.41407-3-vjardin@free.fr>
References: <20250910203826.41407-1-vjardin@free.fr>
 <20250910203826.41407-3-vjardin@free.fr>
Message-ID: <179806684028.1224430.9403089408543175360@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLIicx7nOeKy709U7Tvca8N3S9Ia++ucRt2q3h45TvbsYW8nXosR7NhtUozVmqHY6MP44FSus7WFP1U53MVlGkl/a5+FBI6+JZwrOOo1nkGhzBCy/25b
 U39GdzrtkhH8wqeevKhRJlif9SbFdmDGmSBoAXB8fLSLEdiKXlFO2QxxFdXIqD8ax5yczl+MAATDIM0mbKuEDUyEE67WF1yXAdtTtui1vL62tReUNaQG9YVo
 s31GNeKlTH3Jug+Xf30s9/+cBdacAPXkvzpt/DWMs8k=
Subject: Re: [Buildroot] [PATCH v4 2/2] package/qoriq-rcw: Generate RCW from
 templates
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

> +	if [ -e "$(@D)/GenerateSRConfigs.sh" ]; then (cd $(@D) && ./GenerateSRConfigs.sh); fi

After adapting the obsolete header choice in 1/2, I built host-qoriq-rcw
lf-6.18.20-2.0.0 with the ClearFog CX template selected by that
defconfig. GenerateSRConfigs.sh was present and the build installed a
3756-byte images/PBL.bin. This was a build test only.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
