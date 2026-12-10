Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018B5606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r322WceP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WWAl0ge4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5C9F60B27;
	Thu, 10 Dec 2026 17:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dHbMXY8eeICO; Thu, 10 Dec 2026 17:44:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F119E60B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796924663;
	b=H7UFAFAD253JdrtKmxD2oUHUQgLWPDVnlu5+vj5k8vin84EjCkKhihZFbzvghtuTtI17
	 d1p2L13ezjfxJ9t0afBJNdBF1Wl7SRmSz2ky1JvcKO5/r+oOh96wgr2Q/XrqCBPe6/8E2
	 kF6c5HNJ/cyTsRd5+vjt3hK8q9FzuTH4+VTIrb8tYdUy1jeXqG0DrWvSq9fa4+A6xr8Ks
	 DrUxJNha+Sa60/V1PwtiOW6jUdpunLnB95BqlnERX8EfkiixlFDA/bWPuWk6sEyjkTV8R
	 lSr8DkCm6oV3cFpiRdgC7GIXR3tS5U3BtteFU57rTkc0d/Rv56OmW7csLvcuzStZAtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796924663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GyimyH25uesGydEBmOkOedxL/rRT7WwG6Hc0KPH1878=;
	b=Sdqa5EmfkLuxIRGaBfe9rUD1TfycY3ilAe89/E4FEVp9YDsnD8vLLndE5KvZxidt3wJu
	 ozWjMAD+hLbQlxawZvw7tModygB5mY5sdCy5fbRT3WVTUS7PmHqZMSGql+WRJrEcl8neC
	 v7FeJKBgOMzRnpIGaetDCNjVtWp15PJwIUWL1xBNjJdu60+cFdavgGaYenr1xO3YvsWWK
	 1fqTWZGnUhalHBxVdx6+yPMieDVsJH9VkB7zQN+I17FsE1LKlkajVbBmSPH8mFoNarm4T
	 NJ741XCUeSzsrWPcD/jFBsTtJKjhaEIXgBmb2o4qt0owztP2f/BcYlCtNZMZvhkNafA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WWAl0ge4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796924663;
	bh=GyimyH25uesGydEBmOkOedxL/rRT7WwG6Hc0KPH1878=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r322WcePFKFAla0Q7G1PCE4oc1OWr0Wf09p1zVxHXoYWMSKht7DQwzd6SOx5H/Yq6
	 LHUFt67bLArjQ/o52luSTIh+hdNR+0b9WSVdelXqsSUlxWxptvIl8VG+4wcf+n1WqF
	 /X7w4JMJ1fD6o+NUEYxfeAPllyfaiLYaJZc9kU8nvjZx7Gyl/7sXAvAUT9/C7PgHdY
	 3WEtlJuTsjo09uyC2/6CE2C51/2Mk8ZIzHACSBTPLuV4a+jSrDTLFqY8Vm3XtIZex6
	 cAe+b2PilQNbetdE65vgHDzm+sL9YESP7z8SIFMCX5Ba+xOYVA9U9CSTxePnzcTZJZ
	 aRUlQ1HxZn+Lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F119E60B13;
	Thu, 10 Dec 2026 17:44:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93175372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:44:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 78D6160B1C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:44:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Udko57x8HIx9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:44:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 898FD60809
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=WWAl0ge4
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 898FD60809
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:44:17 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id biBjxfSSV6VShbiBjxYcra; Thu, 10 Dec 2026 18:44:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796924655; bh=Ocrctv4lKMKC1LTYMMh9aH/ibKz4JvlvsRj58aNrn1Y=;
 h=From:To:Subject:Date:MIME-Version;
 b=WWAl0ge4dn74y2tcdu1qh8DGqQaFA3FWjhKPeGYhOfR3aMzHdg8sdzumNGVg5CvSU
 NtLxsST9xn8hMM3J/9TG1mFI51WWm/goOhovw6EM9OkY3afpgfHy0GsetR7uGVXyUO
 yIa+DDIHwfIV3EM7A9pIrDsgfBFDCT+w27ViHewrTD/5/CTnGFTYj8zrDlAdRTcApw
 MuUj/9efm5t3n74Ttbabru+EelMs+BkwApw8RXKNtrtOdA4biU0OshVnLdbnmErekN
 feMLgV4XreHcR4zukCNbG7gD38+yrvx8ROSX2Vlj8QJCOapznntDUNXD2kXavi1lt6
 NlPuDJSARUhiw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 18:44:15 +0100
Message-ID: <20261210174415.383415-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250207133128.3646294-1-fiona.klute@gmx.de>
References: <20250207133128.3646294-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLUs0sCfZrDUUNju59ybPIPzxu7nASIsHMKJv2gCw3Ig3tjUQLdPKoeMuqg5T7kEtPuAvH8vzLYs6PNOqfm/jNksz0uH7/oforPQn06PWqrv6JC8cCzd
 8R+D1rEEACyBnWW8M7F6vjXMw40ZYDN9G9bJemR9phXN3foYTN1ELXNafmQrQo09vsAUCvb9qoLk9J38GwaF9ogypbicHVIg5A9xlkgdOKJ2I+roVRoC3H7R
 JBUt62xNbekAFUTMpUOTrQ==
Subject: Re: [Buildroot] [PATCH 1/1] package/chrony: optional NetworkManager
 DHCP integration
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

Hi Fiona,

On 07/02/25, Fiona Klute wrote:
> +config BR2_PACKAGE_CHRONY_NM_DHCP
> +	bool "receive NTP sources from NetworkManager DHCP client"
> +	depends on BR2_PACKAGE_NETWORK_MANAGER

Looks good to me. I checked it against current master (chrony 4.9):

- examples/chrony.nm-dispatcher.dhcp is still shipped and unchanged in
  behaviour. It uses /usr/bin/chronyc, which matches our --prefix=/usr,
  and /var/run/chrony-dhcp, which matches the sourcedir you add.
- CHRONY_INSTALL_TARGET_CMDS reinstalls chrony.conf.example2 before
  appending, so the "sourcedir" line is not duplicated on
  chrony-reinstall.

Two small nits:

> +	$(INSTALL) -D -m 755 $(@D)/examples/chrony.nm-dispatcher.dhcp $(TARGET_DIR)/etc/NetworkManager/dispatcher.d/chrony.dhcp

We usually use 0755 (four digits) in $(INSTALL) calls.

> +	echo "sourcedir /var/run/chrony-dhcp" >>$(TARGET_DIR)/etc/chrony.conf

Maybe use /run/chrony-dhcp in the help text and config, since /var/run
is only a compatibility symlink. That would need changing server_dir in
the script too, though, so keeping /var/run to match upstream is fine
as well.

I've also build-tested it on current master in the Buildroot CI docker
image (x86_64 glibc, eudev, NetworkManager, chrony):

- the dispatcher script is installed as
  /etc/NetworkManager/dispatcher.d/chrony.dhcp (0755), and chrony.conf
  gets exactly one "sourcedir /var/run/chrony-dhcp" line, still one
  after "make chrony-reinstall"
- running the installed script with
  DHCP4_NTP_SERVERS="192.0.2.1 ntp.example.org" and
  DHCP6_DHCP6_NTP_SERVERS="2001:db8::1 bad;name" and action "up"
  writes server lines for the three valid servers and skips the
  invalid one; "down" removes the file again
- without the option, the result is unchanged

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
