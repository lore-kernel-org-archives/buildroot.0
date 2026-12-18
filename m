Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850AF606A32F
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q7SGVzTd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B7D440FEE;
	Fri, 18 Dec 2026 07:50:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3a8ZaekzxwK8; Fri, 18 Dec 2026 07:50:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8CF3841002
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797580247;
	b=TKOF/822UWWAFM2PmtMA+KwGOJEPpQ8jgkxyYhVkgA/A7Qe+AXvZTymZqJCbbxaJ7mcp
	 TEgwYn9sawD0Xx8kVG11QoOCgvs1FWhCgbGxzFu/Msv5qwoV/6L8HZmocH8HgrvQYvgbK
	 ClskoSTzaFGKaXT1ZL4OcMYns+J4zRZ1KkX33nAbeZ4iX4+KCSlqvNuFG492/T1LtkLfW
	 F9soVrPCVbinTl2qy695xgJkuZ+f7JhG2txZP4rdd8DtVouUxqzo7Yy8IL9/8ohiKlrkO
	 PLmKR73LFEMcdL7y0AQLXn8AjlCLLyoAS0dprtZnoZwIX8Yh+xdPgRxnDPVGXPUHJcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797580247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7W+/ekVbWTndnqQcHKPGKuSb+sbNOaDkwVoY7cuE6mw=;
	b=SlnzU1YRIRvDzz+Z4I2zyrxWTrpfDQrYNZ3u8bZnDSh9LR/wxEGXS10qGyApZvAsDN+i
	 DJoUj8oB8G9+Y5USMz9la6K9nh9ajqbf1dI6zificOBIDaNRHK4teu4AIb5x+aWLdiPFd
	 k+DYAyKig0sm4iFDkhwi8dVwcKe+rA/cru5dMMvMpGcbFvGhsrjGW6NrUDGx4cQj7zBdv
	 ouFki9OMkawWR0rQglv/w0xUnzA4RWfeTYNOOzcjDPHG8L2v2W0/LZ0NlmEUzQPrSsw8l
	 vIYWXkSOh+smKc/wKANxmmhHubWb1n1yicEzjQMRRIov7CI0q071tcFqXxCyVWO5lTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797580247;
	bh=7W+/ekVbWTndnqQcHKPGKuSb+sbNOaDkwVoY7cuE6mw=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Q7SGVzTd9hs8JaI6tkwzydRSnwKygdGkLSEUOIRRqejG5vTOS6d8nKM/aQRSAUB9o
	 gT+k7wpnQEYS29XqSqCBawMJIu/f/dwS4hGON0JrUe0NtFXEI4QkOP7MvSrwDNrZ0/
	 eRxxtpBLgPBUkXmt7V6OsW2oL4Kpf25TVFGIG0RqH2XZiJPn9/KyY3y2A/oiTPF8Tq
	 PzEjpnJscAQuaTRSTQ+DZl6BZsu03DfZDN/OnB74Ex618ddD52XOLoRdiYwc3p4Uxi
	 MQ7Iy0aR9hpc3c6sZAjxPfIKZJ5HqAVlxeztZ3+3vKymlopdvP/TPE7t0VlRqFFASQ
	 NM67Q7M7ZfaWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CF3841002;
	Fri, 18 Dec 2026 07:50:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CC73D111
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 07:50:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B197F60FA5
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 07:50:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PTDSUh1GvT1N for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 07:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C26A360FAC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=bartosz.bilas@grinn-global.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C26A360FAC
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 07:50:43 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5258ab8cf2so291709466b.1
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:50:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797580242; x=1798185042;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=amUQlJL2k7wEjehP/pbLNNpwEIstdOPFck43/JDr3m0=;
 b=EvdmKm2N6rbjhcTuVqFvO9A1DxHQadQCNMrudVoB4XYk+p6Q7TCkTdupNjPisXoAJD
 19L8v+Nhk2yL5NOVBi30VdvH7ygYgTEsg/Hq2ufVu/iNmzmj4yFIeSXoXdUry6IgfuJz
 dPCjIoAWOaqqfxgRSd4g/4dGCM9MTu9iPhbkVP8D7MFEa4h7jaoEtKpgOzyghZfySxZ3
 lME4re+GeJDH3YU42hsEJukGhTENaj6eS1fnpfJB4c9m4jyVTc8egG21x+wlNC5NPZ97
 aYLO0D2bmSIzbDUo69Nbz1iHqWPdaUNwbcmUZJOLvuW4c4ZfZZinDTwpOnns9+ZJ20bi
 F6Sw==
X-Gm-Message-State: AB4q+uEJDULZXyJiWzvTvVsUq2X4fRBl8MWDgDTQaswXyefI10OhopTQ
 J3k7Xr274imxGvcFJovDLID0wUqY7E4j94BHT4nX7bQBrlS+pnfXD9b/+iCQpW8FUl7568hfybp
 lc3ClCA==
X-Gm-Gg: AZFdTZdsySRshoxZKgFqmgGAAnscdO7tluShxsYkdp2ehMuFLqSf4oxXAbrS7OH7uIO
 nYfb1NBMC6gH9ElMcm5D+wTie2Zqu2bbG2TcgkeXE9XPtIPqe1xwSdt+xo6nztqF+ogYYKNtL9F
 vUTJe8z68GfI1N1bKwEgpPF1OJfc3dFdE6449AQmvE5D6L8c46Vz3SirEPF/tM/HQMJqVC3kFpE
 tg2OEuvaAlTNcLsMP9lt0xSbWVtxzkel73SFXEXuIm29j8iqhs9LSbGDLz1geKvthtrbr1gKOKy
 8fVULAAHuKtV9d3URLO4DpIz9yN+EJyP9KCvHc/7CeoEKcwZOIrit+yMYT0/X5OUyQ5pRG/A26F
 qeEo5Jqzs0/ZCanniqWyAlmEtMpPnTCEiCrkkz+xYw8y6WA3ymOw9NnEdqdvS6Atzvu1/kSciKt
 BKpjBGCRE+YP1AVfkoLkWXrXXVEwfvdmpIWXyqktJH+AN9XeGKg+DVBeR8Rw3bHZwW+gL5KRZqp
 EZeIPlTMx7QgeTg4Wk9hLQ3QFlQ46v3gMAgsmb0D/bst0d56nSomdoQqdXBdHVL+rdhztyTj7Lq
 AVC/7VvC2bib0pHYWaGUrJ5QKzVkp20I6GOAwfhJvx3DhMmVM+BPchSP4O8ekuEA3FfqBCIQZcD
 9fhx6xWasUoM8L4MNdolqI8/tuI23kv2D3wtlEawhSPrp
X-Received: by 2002:a17:907:60cc:b0:c55:8652:d12c with SMTP id
 a640c23a62f3a-c56bfbc6d8amr86106666b.9.1797580242216; 
 Thu, 17 Dec 2026 23:50:42 -0800 (PST)
Received: from bartekk-pc.bbilas.ovh (ip-194.4.60.197.edial.pl. [194.4.60.197])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56ff1c7e6dsm19838266b.76.2026.12.17.23.50.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:50:41 -0800 (PST)
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
	Bartosz Bilas <b.bilas@grinn-global.com>
Date: Fri, 18 Dec 2026 08:50:39 +0100
Message-ID: <20261218075039.41200-1-bartosz.bilas@grinn-global.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/pppd: install pon, poff and plog scripts
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Bartosz Bilas via buildroot <buildroot@buildroot.org>
Reply-To: Bartosz Bilas <bartosz.bilas@grinn-global.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bartosz Bilas <b.bilas@grinn-global.com>

The ppp sources ship the pon, poff and plog helper scripts, used to
start and stop a connection defined in /etc/ppp/peers/ and to show its
logs, but the ppp build system does not install them.

Signed-off-by: Bartosz Bilas <b.bilas@grinn-global.com>
---
 package/pppd/pppd.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/pppd/pppd.mk b/package/pppd/pppd.mk
index d854f6a036..b048adfd42 100644
--- a/package/pppd/pppd.mk
+++ b/package/pppd/pppd.mk
@@ -61,4 +61,12 @@ else
 PPPD_CONF_OPTS += --disable-systemd
 endif
 
+define PPPD_INSTALL_SCRIPTS
+	$(foreach s,pon poff plog, \
+		$(INSTALL) -D -m 0755 $(@D)/scripts/$(s) \
+			$(TARGET_DIR)/usr/bin/$(s)
+	)
+endef
+PPPD_POST_INSTALL_TARGET_HOOKS += PPPD_INSTALL_SCRIPTS
+
 $(eval $(autotools-package))
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
