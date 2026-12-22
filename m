Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9260F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W4BJRgX/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RPeFSfon
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70E6360AD1;
	Tue, 22 Dec 2026 22:54:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cejjyieNPOzD; Tue, 22 Dec 2026 22:54:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 551E960AD5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980054;
	b=V5N9YByNFKcR4Mcdos6OBvyPIR62L8SKPuUKiq2ktAlbqaM0qkAyoAImAEPCUiNSI/0k
	 tvY8h0aIsWCgWrOuKQSPzXSQ6s8rtSd201ftZrWxB7p5rngAenKC9a4p/jXMxGEWQL8Ds
	 HFzcYRjmQAmeN5C8yQh57WX4UQtx3+fvUcuBMADlBaj+w37So3ti4isY07w1fyjngUnFx
	 lGcugGwG1i+RoxuBBr4l/taHfNPrgH9Hk3OscOe+c9mdTiw408May64Fqee/+5/YbicSE
	 xzYfEjNPQIeKDdKRAjBiY1XEsw+Dg/mmHfZX35vUBX90OLvJKlEFeHpsgE76Qdq4wRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=t+NAObBlD2z8fUmcApWA7S7RIGlFVjZWu/IMj6B/3Hk=;
	b=nYCpC9LGnHfhelBXw2xhlfcYkgIqwolAd82URaPrD6WYxOotzxpYDjuttql/QlfMqQCC
	 qFqYSNVujSzWZlrUtUtp0Fn2piXyFSrdbgNfr52SHFB7X3GHBaJ+Lhcw0XGk/hX4JYwAY
	 T7WxKTW1kvXuLRKs6I/nZlKiEylOcQOvO481+CP4v7iQxBrXYS8PlMpzm7SieW3u7m4eb
	 s1WDmmwKC9b7WKC+aH8w5lrDYqj90CZXV+m79kef4wU74ijm5zC65aJAoxBCBU9J0+Ljz
	 Z7VGFe/A5NnJ79T1yK5ZaKzEY8WtFBNRUWuOGNJOBVzDenBZj1l1c4V32/qtCc8Wqig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RPeFSfon;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980054;
	bh=t+NAObBlD2z8fUmcApWA7S7RIGlFVjZWu/IMj6B/3Hk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W4BJRgX/13H9jl3WBRKcTeRVqI3Ji3WfAjVLZqAhg6DkpJljAJh5r0PjDZQsOZtQx
	 qCRuM6wIujchcV1KP2A1q2AzTNCGRqkukZGS+1NIC9Fz9WL2FhU6X6SMgVapadsHJB
	 sQ+tlYjpdFKTmgtsBXwTpP8ILV6B0RQmYVYZFQLBV4cMXmnC3YS7ksoeDgoMNevhsa
	 owvkTM3n7aQtJ2Rdvy2HN9tVv34HCm8vgd8RzUWEwxnoTEZRd2DCKZf8ev/REEEPxM
	 so0dr3bPEWVzVATCApBUy5+Xg1HQYSUMYZ+lf08dFBGgZMZyXIlirDhi5p6IJjntzy
	 X0kvMwjdd4s8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 551E960AD5;
	Tue, 22 Dec 2026 22:54:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1409730A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0450760B20
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NZDBve1ZpqR for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D902860B0D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RPeFSfon
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D902860B0D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8kExSD2yW4Wdg8kExf54r; Tue, 22 Dec 2026 23:54:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980050; bh=so5SeNuaoseABBpzcA+gbUQPS/ZF9hYwEDC61gC/7KE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=RPeFSfonXwYTReO77H6T6au2znAJeUsBFkgDeic62tdFl2iiyKOKU8ILMLYeYbT3m
 tEHJHNj83Q8ocCH0FkWKFca7JLQTjInqJzKqZHDh14aUCd6Pen3FFmVnx/FsJv6FO1
 3T/OhZygefzfhjUxP60Jrj5R0/hr6jslCSqErixe8ghgkWk7ON5lX7p6NDEBbehyRr
 xt/CSOnW0D3X6+g5hiEO9ZpXhSBIoBR3kRCaGCrzzwcaOwiFJFAraNXBTzu/Sxbk1r
 fdipHZOJaUH3HKBJV1n0rPy04eXPEV02ibix2tsQAfUI+6b6vxFnQBQxadl4mefTnd
 Mgefg3WuY2TSg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Di Carlo <a.p.dicarlo@gmail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 23:54:10 +0100
Message-ID: <20261222225410.1491465-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260330144553.2525883-2-a.p.dicarlo@gmail.com>
References: <20260330144553.2525883-2-a.p.dicarlo@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHVRZrc0J4WihXrFrYHQ9Pd3IJA3kb5NCf0dCdqsnxyusMYJgWx71s1m+auqb/9TdxHGai2naCe/tmcYN0kmywUhnhgWOwohmhMFYqbCYCV6E1bwth9e
 gaauO7IXthfl0/WJDya3wjvLJEqwUdSG+sTBAZD9QCsFZLXUV2nhZ+6IOaZSd1JxGMZfbkmYgYPE35wSZVO3kuRSZqnN/9Tmudn+KHCseMmRpke4DGNrC0dZ
 tdAla5qIE1pXKawqGbrCck719dFRJAWaC2561++7HK8j+/cWe29ma/TGOKLGXWwW3gvo3R7Lur8qtuwiW+UqOQ==
Subject: Re: [Buildroot] [PATCH v2 1/3] package/gst1-plugins-base: if libdrm
 is enabled, make use of it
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

Hi Adam,

On 30/03/2026, Adam Di Carlo wrote:
> This formalizes the relation between the configuration option, now
> automatically aka randomly set, depending on the state of
> libdrm (BR2_PACKAGE_LIBDRM).

I've build tested the series on top of current master (033496e3b6),
bootlin-armv7-glibc, with eudev, libdrm, libgudev, gst1-plugins-base
and gst1-plugins-bad with the kms plugin (gstreamer 1.28.9).

Patch 1/3 fixes a real bug. On master, in that configuration,
gst1-plugins-base is configured before libdrm is even extracted, so
its config.h has "#undef HAVE_LIBDRM" and GstDRMDumbAllocator in
libgstallocators is only a stub returning NULL. kmssink is still
built (it depends on libdrm on its own), and it calls
gst_drm_dumb_allocator_new_with_fd() and then g_assert()s that the
result is not NULL (I only checked this in the sources, I haven't run
kmssink on a board). With your patch, base is configured after libdrm,
HAVE_LIBDRM is defined and libgstallocators links libdrm.so. I'd say
that in the commit log: it is a much better reason than "randomly
set", and it makes the patch a candidate for the stable branches.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

For 2/3:

> Disabling BR2_PACKAGE_GST1_PLUGINS_BAD_PLUGIN_VA was also disabling
> DRM support, and that in term mostly crippled KMS support.

I don't think that's right for gst1-plugins-bad 1.28. There the
"drm" option is described as "libdrm support in the GstVA library",
and it is only used in the top-level meson.build, as:

  libdrm_dep = dependency('libdrm', version : '>=2.4.50',
    required : get_option('drm').enabled() or get_option('msdk').enabled(),
  )

so -Ddrm=disabled only means "not required": libdrm is still detected,
and on master the bad config.h already has "#define HAVE_LIBDRM" with
the va plugin disabled. HAVE_LIBDRM is only used in gst-libs/gst/va.
kmssink is controlled by -Dkms, which already adds libdrm to the
dependencies. Indeed, the list of installed plugins is the same
before and after the series. So 2/3 is fine as a cleanup (an explicit
-Ddrm=enabled/disabled is better than relying on detection), but the
commit log should say so, without the KMS claim.

For 3/3: "udev" in gst1-plugins-bad is "gudev support in the new
VA-API plugin", only used in sys/va/meson.build. With the va plugin
disabled, libgudev is now built before gst1-plugins-bad for nothing
(nothing in the target links libgudev after the series). I'd put it
inside the BR2_PACKAGE_GST1_PLUGINS_BAD_PLUGIN_VA block, for example:

  ifeq ($(BR2_PACKAGE_GST1_PLUGINS_BAD_PLUGIN_VA),y)
  GST1_PLUGINS_BAD_CONF_OPTS += -Dva=enabled
  GST1_PLUGINS_BAD_DEPENDENCIES += libva
  ifeq ($(BR2_PACKAGE_LIBGUDEV),y)
  GST1_PLUGINS_BAD_CONF_OPTS += -Dudev=enabled
  GST1_PLUGINS_BAD_DEPENDENCIES += libgudev
  else
  GST1_PLUGINS_BAD_CONF_OPTS += -Dudev=disabled
  endif
  else
  ...

and say in the commit log what it enables (device enumeration in the
va plugin). Also, there's no cover letter, and the series doesn't say
what changed since v1.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
