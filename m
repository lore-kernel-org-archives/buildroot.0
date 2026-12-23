Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B318606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QfJAd/8S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyFeVGUd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 102BA40B09;
	Wed, 23 Dec 2026 10:12:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id flfmXYjDrXZH; Wed, 23 Dec 2026 10:12:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2409740B0A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798020737;
	b=AVY+44iDRMFGJjGdtzfoCms6vM2ObRz/DthPVcD4gYASfEhLZ4/pdjWMZm1ruKIO+3rt
	 cu19rbgCbX/QFI7XSYQrHS5SfIMDKCWrnA8lemWCq2yvdzp5+O4ANhwWxesh8/MHBFrhI
	 gIHSV6tM0kinVRROvaRTVsLNGUc/zYrcQN1U48/LzPCUEKrmqne3fbU95ZYMZDsX/5mq7
	 1kmqAu4LBU0+e/oO7gGN8h05UJZ0Y5EttQKntlX7QayTFQNh5ue3zdDldPTeugXzBUoTv
	 Xwt7o1jKr+dkQudtUMboepxMiq/pIa8h6Fg5LF8bKoFYr+d9YwiTw0Vzov77qgggQhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798020737;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=V446cGTmPYkBnPa3NqqxX0vIJK2/raR5heVoopZ55s0=;
	b=A+Pm1IoSSFKKXuxIK3auJz8jlst8Pui0TrYX7J5wKXlXJEVIWHCvIBgdMCRj3eD/ChDT
	 /yBzJ81cmQNruOk+UJGg653MdqXgRw9Bb1KNDF/zcAzRcqHwWODfwqmzOUVsO1nPZrnEP
	 0RKXEbRcsgIK4PaYDvz5HZ0N4RoB0sB+fNljbria+IrcMWj2Nn2lM+1GmPT57KrzkvbB6
	 kCczzp1Ais41TkUH/R027CQaHLMnePrIsJaew5o+6zqqTVpopCORIZ129K/t1uJY61f/Z
	 G0LTrV3zoD0WuV+RDaljRQ75T5+plTYVCqCfQyVgYweQuktw+IS3sddFTjh4bnS+aeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798020737;
	bh=V446cGTmPYkBnPa3NqqxX0vIJK2/raR5heVoopZ55s0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QfJAd/8SZkyIajz9/1R602keG0wR6pWFx2o92cBY91u/n/dev6YTS27hz+yk44BGA
	 mg1qGkkPMaz2e7UQ/7jyi4VO19YoZJtZa7QlJXCqIAMIUTPEJ2quorO6unxbwZuvCr
	 7x79LqUhNhpeEUBNj2VAjP1jNxBOhkBY8jKwcf73ejK8oI8Gtj/Q8itbZufF6ZcO19
	 AyxGqv4cUFrqK4AxoOX+2LepLHbgA5ZFWS7F6eFs+SDTO/qXgYsU7nbwkWAqDGi0bW
	 LKqobyToB//FpEQ8uQvWotQ3sZ10lEhK4k7jPtRvKd0oicfvRF5c9Rz0cL1hlQLVIX
	 rN8QYE5wn0E/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2409740B0A;
	Wed, 23 Dec 2026 10:12:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CB996105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:12:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD3A5808FC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:12:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 52aeGB6yb_rH for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:12:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C4B180934
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1032"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YyFeVGUd
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com
 [IPv6:2607:f8b0:4864:20::1032])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3C4B180934
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:12:14 +0000 (UTC)
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3bba3b1ef79so1034953a91.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798020734; x=1798625534; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gdR+AH1M8v8CLgc5MVWEdEp0+QMxIlzjIa2ohz8r1Eg=;
 b=YyFeVGUdVIvVLo1hBO6AuiRZuBtR20wt65wD5fmT8Icvs8rpk8D0PyQDqfhqgV1auP
 vwi9qPKhK0Qw1f/aMXVbhLbns1xyHSVjcENlcn+EyMz78MaybcLqaxsa3BpMoWrzgfn4
 OHX0NQbdv8TS/brhp4OrDg9iAyMmrK5cVxgtv95JdiLDS5VyU0eismagl8q6UpqePAOe
 4QJjlxaNdKm1iU7cYiMtXX47oTfSkucrb+qeAuIl+TpjjnYyY/+40q3cvqV7Wc6EUpMy
 3MNco3ETGrA4r2pmqYN6By9PZWI/sPLub84j4q4OITZ0GlseFDck1osMp74HDXBhyyZb
 Qdvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020734; x=1798625534;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gdR+AH1M8v8CLgc5MVWEdEp0+QMxIlzjIa2ohz8r1Eg=;
 b=yENK4jmCIhX6TU60ySGy+XKCk81fPEKCZZKH4rZVlbqUysOVl05/uWvatDB7BPRwow
 TpvPOH44otvAftzD0j22EL/U/AS7IcnGlNacTzakqKGX08Iab31nnhAvrwHLgxIAxbtM
 xjPARYr/LlJ/grZ6+Q+141B2U7QNueUCfOesyD4HM536MGWZxSlEonjEB+oKz1kDlHcX
 nt/CFsV4G4iF8N5kZmwCmkU04rJ5w34dcYWavpCDY3k3j3ouzQ3B1YiHWlSC39HzcDM5
 yisDdiO3igBP7WmPIKjqNJS1tLrGreB3jL6iJv61Dbve6TI+9lqZ0Gd/hazztIRDasi+
 0V7w==
X-Gm-Message-State: AB4q+uHTe6mKgsdneGgKtIRNNN28pHeCBRjNrj6GPg/pRtjbGYfGaG+7
 +K0xun5ObKNeLWyU8QnzyLHJ1dQ6OK2mvMTd8vfaE64d0dnzuwJ7je+SRkJ6qw==
X-Gm-Gg: AZFdTZdjtMmdRmDbA7x6c8nSw2NtMy/fpKMWZS4zCmjd+JU7LauN9zvM75OOwZNtZt4
 BBAz1oYZVlYX/rCqoEi37zbJRf3mHGHZhJpto+PxAON6S7rPFEuIEPmJXbbpld1jPyMH1VDCsVm
 IeEZ6jKFD2yMMZjPA/NHJw7goqR4BbECFGNhVZM37fUvq92DD2QihYBkpPl5744AnIFIw4YwsW+
 DNsynxoomDKJpSTmifDBfwMmKeY8wdyC1UgXp6tmpQw4I8z9TL6p9+m9LZUXjzTKxRv9z1yakde
 Crn1oPKrjbMAAkcK2dgxLhVO1gY1Dn6IsvhzGzR51aSPtqS9ctwwPHWlJGKIl0xrZ1uJDxvjx6H
 O/IDRzjUZ2xsk2Gvl3sF9Pl+8wjQhkllVeTLYQ5JvQQ/NGRbsJCWG2Hj+EOYZg4UMJzJ5UFYYAx
 RH1Tyu9qMX1ofK3dM4mGL8n2DIc2Sg4PMuDWK/vVTrJliGJ05Sa+LtssN9vaQ/1sFZ+mtvVJiPm
 uSG3M+y/iFGagp7WxGhm7j2sW+cyOUTN40EdqAuNYiUcwD9kr2rt2EjvZ0qxFAb9eecZcxwvN2n
 Jed4xH7g1GsfxUh0PXGm8nFI9W3NoMK65n5N9iKeupHQolrbAvI7St47xYTwxtwgADjntpe2kzM
 67rXKq41bFyIWYKdf7OQH8RXd7kCzGA==
X-Received: by 2002:a17:90b:41:b0:3b9:497c:9dc7 with SMTP id
 98e67ed59e1d1-3bbbadf70dbmr4333941a91.0.1798020734160; 
 Wed, 23 Dec 2026 02:12:14 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6f38fab0sm17143841a91.1.2026.12.23.02.12.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:12:13 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 15:42:09 +0530
Message-ID: <20261223101209.2487329-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260308182009.38009-2-chakrabortyshubham66@gmail.com>
References: <20260308182009.38009-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] DEVELOPERS: add Shubham Chakraborty for
 ccrypt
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Rebased onto master and added F: package/ccrypt/ into my existing
    single DEVELOPERS entry between package/ccache/ and
    package/dos2unix/.
---
 DEVELOPERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..be1cd25c25 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3141,6 +3141,7 @@ F:	package/wolfssl/
 N:	Shubham Chakraborty <chakrabortyshubham66@gmail.com>
 F:	package/bash-completion/
 F:	package/ccache/
+F:	package/ccrypt/
 F:	package/dos2unix/
 F:	package/font-awesome/
 F:	package/htop/
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
