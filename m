Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D11F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rtqlrZkA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=db5lYV4v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8554605D3;
	Sat, 26 Dec 2026 17:57:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wwui5o-1GqHD; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C1CA9605F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307865;
	b=dM1UD6pce1rIrufMmMPqQG5RtCmwbsdJNDcdqMcRhEEGQdsoBA7RvbUKupcL5BqzO4Jq
	 qXN9utwiBWR8sZDh9ckiH2IO0Eobq6v+9M34YuExGYNf10Wm7lZtImmZFtg8ZWM562YOP
	 VYkOfWm8C2ah8Mwva6C5EEbHBLsAejd5yBHF1LoLiMT48ILMOh3NALodYQ0nBkxXLH57d
	 EK5rH4wXzsUr9DJqB/WoQzKxgCqRPMkGA+8FoW5w/2PIHY3XtJ0Ek6bYqIW1NoEc6oLG7
	 Q+3QEYx90o6YdjmcofekMXP9Imi0srwKDI+i/NYzycAVsDD8+NjBNdYg58b+LaidH0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cpEBdOHzneoMvWuY90/0TgATFXBMR5vyHbypDitU9Gw=;
	b=hgIW+/TRupMUA77vhj7lKcpZbC3uVANyTefGL8PtjSFn4xD5pJz27xZ1apRpIe3JibYm
	 85ZpuhwyVGhbjKzvQBX09wGK5hXcmafgW0mq6c9cHagpeYM8VS92KrMJ7NWZ0MHo59+qu
	 QfFpkYsalfVUhgCfurIHF8y4xoNHFP28b/G+H4/9+ykluZgLUa10CenuGEQ64ys/nBJjy
	 bXaERpzbLSn3E6C4WFcn7ET3131jPxOo3XMPUnMCiIo7gPPelcqBfjyzbITtDZEkCcPrH
	 0uN+BY6UNfZsFFfNr8KgSrISDWdNYOEQSEWF0CPlGAkeFpuccugQJxShyUTpXN80Y3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307865;
	bh=cpEBdOHzneoMvWuY90/0TgATFXBMR5vyHbypDitU9Gw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rtqlrZkA1OSsu86K8nKmh52X3nKAJBt9xUOxWPhDxCaiC5CnLWze+KOq5gom+t6U0
	 mbyGSz/rd7tZXzio9hhB+/kQX6FRMfm2E659tEyY+6VbHY91D/wqYJ3Y3XMI6d8CtG
	 H503uID5qv4pw6LgIfpwPJ173r+9v9J+GmoirgLysF7aoD/CJERY8whPNuxajRpl1K
	 Js+nCADu8RJN9VBccM23jSIU97HKMtaTTWTZ5mzwqri6dfqdg+5DNGQtcxmRf14wZs
	 BFn+ihGwKJaDgOK1Z6QXopMzascBMX7H334X838xZZ99BoPnHy+EaQ1IIN4ezR/nYC
	 jBr98GhnLsNyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1CA9605F5;
	Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE9CF2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C48A140087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ZCGa922TWM2 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:57:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 13CC54004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=db5lYV4v
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 13CC54004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:40 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hW1Rx92avct6mhW1RxIw3V; Sat, 26 Dec 2026 18:57:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798307858; bh=gLi7IWDFpzI4QflDLzI1DB2QhtSKglzOptMkVtffjt0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=db5lYV4vd1OzVrGXVM3UFkIKFV3mhPwx8drDAbamsTeFcnzNxfQpIW1kbkd/b+50d
 RJcRQr5NnD41cqWEJxDyol00mNNLu1b1udE+kkpSQLuKYFgfw3aifEx82F2Gw5FzfM
 40Pk9Rzs3SwI3Syb0mHbPxiOLDNg4HRerGDshImDtbRTn4vcMm5C85E4+2Js0cgSTf
 zjsDnwoOGk76ENgysDvVhv1RlS4zEENPc0lgHDJPs3/mea8JUj7GWE7mHbjXxdZVTW
 2xneMjP04XWgsOFf/ohmayITOdObPEt1vuu9fcKajxhG5wevLL75JHyDv/ytSF4Lmn
 AHrXu8c2cEl6Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, geomatsi@gmail.com, lkundrak@v3.sk, ju.o@free.fr, 
 kanakshilledar@gmail.com, jan.kraval@gmail.com, kanak.shilledar@axis.com, 
 dlemoal@kernel.org, michel.stempin@wanadoo.fr, jagan@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com, festevam@gmail.com, outtierbert@gmail.com
In-Reply-To: <20261226163840.397707-2-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
 <20261226163840.397707-2-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 18:57:37 +0100
Message-ID: <179830785782.3509704.13871216373183707905@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNfzKVxALTdG1Gnir7C4WduSoA7VNdBgF3OF2MbYL9FXdmkXK2a14EpeAV6bt0rTCHpoS9egU3xVr0LQnaVeBWgGIlNFJ2YH9+xxXLlsbdzR/UWuzw95
 /eouwg8XCj0APSxZ9UMpXamMUUe89aiwzYxD7XUTbeIf3NlmZgbZbfaZnUkQj7RQo0yQM680LT+W8LdPlHWgW2bZTVGIY80+VSJQz7pTv6sjj7A78NLU1wDE
 Foi++wKpSSfrQVIkhaRC7rlENEXBYyvflfPdP0kGHVX/LzQh5EErv+Vk8cIik/o4D4SfYHCJmITk2BBvgZMK4jkkg8rD8Nn6ePl/G4imjKqGJLRamNTEMbNH
 i0Yi2DsBvUuB5l7sdnQ0Q242n58eN1lgrGhNyK6hJ77YZ4JSoQCIV0ZNOI3lwjeZMj9uBaEIu+/KBV9W0IUPyILRS99vE/7E+1tPZ8Bq+76FWEQrAfaaNB8M
 3isO0uTxzDJ5BilabwvutRN36GnFIEJSBvVRSVtBwkjzNLLDyE/RPyqocuGZuBe2OIqx7TKQ1z7kn12S+Te8KYwaga791FMPttuX54NZmBr390EF9ItipNiS
 +WSzEUg7UOKi86yqDON+6WzqKD021D5MWqyRSsaN42jiY9puKendsu0hheXQNQEY7N/5IlRFI1iYodpy9AFYRXoS
Subject: Re: [Buildroot] [PATCH 01/19] package/wpa_supplicant: let wpa_cli
 save the config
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +update_config=1

I tried save_config with a dummy network. It failed before this change
and worked afterwards, but the file containing the PSK was still 0644.
wpa_supplicant 2.12.2 copies the original mode when it replaces the
file, so any local user can read the saved key.

I'd change the install mode in the same patch. With the change below
the file stayed 0600 after saving and the network was still there after
restarting the supplicant. I used the none driver for this test.

--- a/package/wpa_supplicant/wpa_supplicant.mk
+++ b/package/wpa_supplicant/wpa_supplicant.mk
@@ -283,7 +283,7 @@
 define WPA_SUPPLICANT_INSTALL_TARGET_CMDS
 	$(INSTALL) -m 0755 -D $(@D)/$(WPA_SUPPLICANT_SUBDIR)/wpa_supplicant \
 		$(TARGET_DIR)/usr/sbin/wpa_supplicant
-	$(INSTALL) -m 644 -D package/wpa_supplicant/wpa_supplicant.conf \
+	$(INSTALL) -m 600 -D package/wpa_supplicant/wpa_supplicant.conf \
 		$(TARGET_DIR)/etc/wpa_supplicant.conf
 	$(WPA_SUPPLICANT_INSTALL_CLI)
 	$(WPA_SUPPLICANT_INSTALL_PASSPHRASE)

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
