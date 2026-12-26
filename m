Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A647C606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N/uSdYHH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JcVfYT6p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7883C405F1;
	Sat, 26 Dec 2026 21:23:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1LXSrfTjRj6A; Sat, 26 Dec 2026 21:23:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 874D940581
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798320218;
	b=JQPtPcLWKxjfGmtfuB8JNrypjuCR0N13I1sLtYCaBEuQtjxWdu9TyTxtNfpRlpBPAOBB
	 1rbjPjZTY/UBJEaE+4N4OTrN/kut8bPkbwd6fDGzdHO0y79DGOTdTX27/YQwQr9gxpPaZ
	 tBZKSzpBAW2WJ+yx+cfQdcDQr7Ip9+m1gP9eyyvu0VBrPsSjmqhXxpZw21vecY9X/rh4V
	 CDsHF2N8988MwCZAujge9CaTQzu3xk3XOJD8h90ViTGPeWDA5BYwFEZ5H2v8aKbnEBIX9
	 7VmTVb5sJ29ZEPbgfLAV3zxrRXuDAdJLaeY23CakDsQs+5d1sMC68xqK9Q/QETv5l8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798320218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BMEN2FkIDtWwvODj0DODZx6RNhplWnbaCN3+SKAkqy0=;
	b=LL5klMPOPx29j2w7BE15dwNE0pQue6QbOhzpoNBehH4xB1jIQj0yUI9D4uRQFGazExBB
	 krPctAHd1ZIE3n1bIASPECFF1AbC9reQRm0pcnv6+s4lM8GREtQ5fbAEmkY5fT/Nu74ES
	 QeNATJaHdifSLBU2ysC9hHcaRtAT5RGUfhE+kx4XV1ncXszccBYqwRClvyK2Tl9pm0rvl
	 novKP3p+O+vHC+qR5yfy/KPpMF6R3ZPizHYu8XBNGSkd9F7WKZXUvJTT8C8y+J+LWK79D
	 lXw66+0otnKs3HKg4emTvtd4D9+j7E4eh7KlH9SKaTPiL1FFdDt+HbmvBv6xpbQ0F/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JcVfYT6p;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798320218;
	bh=BMEN2FkIDtWwvODj0DODZx6RNhplWnbaCN3+SKAkqy0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N/uSdYHHQf6eznWc/eG1KuX4dh20v0VNcqaCeA4pfaVu9bdgxPoBELvOY3+myV3eh
	 3x2I9SM9yuXpKhSec6nKKd2GzI8/BQlLy/iVIXFT+jGHDhlfXDbhPe6yG6tMbcWw7A
	 jZmu1m0JtmzxdVQZuwkPE0F+8DgEsTPnu4iZdQpKSHjFNUofQMb0LplkFJAPN6W5Nz
	 xa9/cQGye17LkvvFhYOES/HO6YA3quNweiRQGAQVSCSxy7IIpLL22UTwo3veKTvan8
	 FsBgxmi5kob7BsUjuZnlhHaobcMkDN9/+zLNhNdTb3QcOL+A5DZnhpz4/ptsIuUTJy
	 DS10h6U/vMMZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 874D940581;
	Sat, 26 Dec 2026 21:23:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 481BE75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 39E47405B3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KVVg92MdTJ6k for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:23:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 14534404F2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JcVfYT6p
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 14534404F2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:35 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hZEixIUF6bYILhZEjxi9mb; Sat, 26 Dec 2026 22:23:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798320213; bh=BNkr3WS8yxLPtReaCOMFmwvlw5FdoX5vus7T/Qo6wYE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=JcVfYT6pbCgn0ShZo5u3JkhWl6F2bAUBU0w4QBbixCp53kIUCmqRckHPssDkv34Qo
 RKcnUwtnVxwH7RNbE6rHXyEVFwUfjUf3zqMvxh4hGe5Hus6IK4wJVtYCvuTbo5Y5wr
 pXFCrrIh99K0GH/gUKd+oQwA0ezp/TnRy5DutwKitlhkMFBTn2Q9wAB7kwwKQVd36w
 kJV2sZvaoFt/ivUGWwjrmYY9MFWHadu8xmgh1hzgZl+HcHHdrPa5KyLEytLc+znaRI
 ywNOLr20+WliYAiKBmqBIoKo55GBtYTQlCRmjNxe7658+G63GsY2Ox5SfnHurefGTJ
 JgvsyjEUdqjOA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Sergey Matyukevich <geomatsi@gmail.com>,
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 26 Dec 2026 22:23:32 +0100
Message-ID: <20261226212332.3694084-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226182332.679010-2-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB3Mrmu1wxQAQwNx0ZHIFnjEhGzKOIaPchYTGPGdKWt+JFwHmLLZDrts2Qut+Lfc4CM+8MuHvzJHuQktEiwh5PKZOnb82BSvLIXkhk4pIYHOInxouRxX
 eJe1y4I2vvKrgykKQJpkGzHytJZHtc+uJ5Hd0urjVpjAkoKyNkvnnv5N7kWjCNxOMKBJXWtYagqhravQrY9lwo1s2B3V0Ydp3EPyJRjiya5u9darwqQ1o3SK
 duw8o/CDFdz2zidiyvZJrJ8GW/J6zQPWarTIuVegbTmCQ0ZNq5nRA8+jc7Q8uZ+U+EaBegrtI8nT4kb5Q00uFZ2rJ3DZosqzT37mi+guewkkZATPQVmzktAT
 ydogbZhIvom5Vle4NVtLyQF8ZkfY6YxNAfmF+T9c4uGQEXjz0TYB3S54UKg+unI5dME/U8JTrNoLbD/RcG5fbvY8dBGb0AHQLKhmsncS6Dv9UsBBQl+ZsOld
 H3vmf6jS4FXNHjKNjuwHds1o081bBEbIBFdxNwpehlmuo+A17RqCVlT3GAJ5d5/6myEqoDVUejfADh9dsfZKcGfE2AqbmxlUJadpwl32qJB42yTE98LvpbAy
 xNqAXdnfEIjhqN/zCEiCWhZ1Pfv+1Rb7D55Y7iaaIgRcLgb6eBb4cQfshD9zqsoskX6cwlQ9hJFn8AfD91WzXZIKgiGKOUgHg4wckc5rb4cc2bBybXK2yzfr
 ulC/NT+OUcg=
Subject: Re: [Buildroot] [PATCH v2 02/19] system: add an option to set up
 Wi-Fi at boot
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

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
